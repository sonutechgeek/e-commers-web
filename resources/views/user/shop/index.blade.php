@extends('layouts.app')
@section('title', 'Shop')

@section('content')
<div class="container">

    {{-- Featured Products --}}
    @if($featured->count())
    <div class="mb-4">
        <h5 class="fw-bold mb-3"><i class="bi bi-star-fill text-warning"></i> Featured Products</h5>
        <div class="row g-3">
            @foreach($featured as $product)
            <div class="col-6 col-md-3">
                @include('user.shop._product-card', ['product' => $product])
            </div>
            @endforeach
        </div>
    </div>
    <hr>
    @endif

    <div class="row g-3">
        {{-- Sidebar Filters --}}
        <div class="col-md-3">
            <div class="card sticky-top" style="top:80px">
                <div class="card-body">
                    <h6 class="fw-bold mb-3"><i class="bi bi-funnel"></i> Filter Products</h6>
                    <form method="GET">
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Search</label>
                            <input type="text" name="search" class="form-control form-control-sm" value="{{ request('search') }}" placeholder="Product name...">
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Category</label>
                            @foreach($categories as $cat)
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="category" value="{{ $cat->id }}" id="cat_{{ $cat->id }}"
                                    {{ request('category') == $cat->id ? 'checked' : '' }}>
                                <label class="form-check-label small" for="cat_{{ $cat->id }}">
                                    {{ $cat->name }} <span class="text-muted">({{ $cat->products_count }})</span>
                                </label>
                            </div>
                            @endforeach
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Price Range</label>
                            <div class="input-group input-group-sm">
                                <input type="number" name="min_price" class="form-control" placeholder="Min" value="{{ request('min_price') }}">
                                <span class="input-group-text">-</span>
                                <input type="number" name="max_price" class="form-control" placeholder="Max" value="{{ request('max_price') }}">
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Sort By</label>
                            <select name="sort" class="form-select form-select-sm">
                                <option value="">Default</option>
                                <option value="price_asc" {{ request('sort')=='price_asc' ? 'selected' : '' }}>Price: Low to High</option>
                                <option value="price_desc" {{ request('sort')=='price_desc' ? 'selected' : '' }}>Price: High to Low</option>
                                <option value="rating" {{ request('sort')=='rating' ? 'selected' : '' }}>Top Rated</option>
                            </select>
                        </div>
                        <div class="form-check mb-3">
                            <input class="form-check-input" type="checkbox" name="on_sale" value="1" id="on_sale" {{ request('on_sale') ? 'checked' : '' }}>
                            <label class="form-check-label small" for="on_sale">On Sale Only</label>
                        </div>
                        <div class="d-grid gap-1">
                            <button type="submit" class="btn btn-primary btn-sm">Apply Filters</button>
                            <a href="{{ route('shop') }}" class="btn btn-outline-secondary btn-sm">Clear All</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        {{-- Product Grid --}}
        <div class="col-md-9">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <span class="text-muted">{{ $products->total() }} products found</span>
            </div>

            <div class="row g-3">
                @forelse($products as $product)
                <div class="col-6 col-md-4">
                    @include('user.shop._product-card', ['product' => $product])
                </div>
                @empty
                <div class="col-12 text-center py-5">
                    <i class="bi bi-search fs-1 text-muted"></i>
                    <p class="mt-2 text-muted">No products found matching your filters.</p>
                    <a href="{{ route('shop') }}" class="btn btn-primary">Clear Filters</a>
                </div>
                @endforelse
            </div>

            {{-- CONCEPT: Pagination --}}
            <div class="mt-4">
                {{ $products->links() }}
            </div>
        </div>
    </div>
</div>
@endsection
