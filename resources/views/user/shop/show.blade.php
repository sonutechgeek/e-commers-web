@extends('layouts.app')
@section('title', $product->name)

@section('content')
<div class="container">
    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="{{ route('shop') }}">Shop</a></li>
            <li class="breadcrumb-item"><a href="{{ route('shop', ['category' => $product->category_id]) }}">{{ $product->category->name }}</a></li>
            <li class="breadcrumb-item active">{{ Str::limit($product->name, 40) }}</li>
        </ol>
    </nav>

    <div class="row g-4">
        {{-- Product Image --}}
        <div class="col-md-5">
            <img src="{{ $product->image_url }}" alt="{{ $product->name }}" class="img-fluid rounded shadow">
        </div>

        {{-- Product Info --}}
        <div class="col-md-7">
            <div class="d-flex gap-2 mb-2">
                <span class="badge bg-primary">{{ $product->category->name }}</span>
                @foreach($product->tags as $tag)
                    <span class="badge" style="background:{{ $tag->color }}">{{ $tag->name }}</span>
                @endforeach
            </div>
            <h2 class="fw-bold">{{ $product->name }}</h2>

            {{-- Rating --}}
            <div class="d-flex align-items-center gap-2 mb-3">
                @php $rating = $product->average_rating; @endphp
                <div>
                    @for($s=1; $s<=5; $s++)
                        <i class="bi bi-star{{ $s <= round($rating) ? '-fill' : '' }} star fs-5"></i>
                    @endfor
                </div>
                <span class="text-muted">{{ $rating }}/5 ({{ $product->approvedReviews->count() }} reviews)</span>
            </div>

            {{-- Price --}}
            <div class="mb-3">
                @if($product->is_on_sale)
                    <span class="text-decoration-line-through text-muted fs-5">₹{{ $product->price }}</span>
                    <span class="fs-2 fw-bold text-success ms-2">₹{{ $product->sale_price }}</span>
                    <span class="badge bg-danger ms-2">{{ $product->discount_percentage }}% OFF</span>
                @else
                    <span class="fs-2 fw-bold">₹{{ $product->price }}</span>
                @endif
            </div>

            <p class="text-muted">{{ $product->short_description }}</p>

            {{-- Stock --}}
            @if($product->is_in_stock)
                <div class="badge bg-success mb-3"><i class="bi bi-check-circle"></i> In Stock ({{ $product->stock_quantity }} available)</div>
            @else
                <div class="badge bg-danger mb-3"><i class="bi bi-x-circle"></i> Out of Stock</div>
            @endif

            {{-- Add to Cart --}}
            @auth
                @if($product->is_in_stock)
                <form method="POST" action="{{ route('cart.add', $product) }}" class="d-flex gap-2 mb-3">
                    @csrf
                    <input type="number" name="quantity" value="1" min="1" max="{{ $product->stock_quantity }}" class="form-control" style="width:80px">
                    <button type="submit" class="btn btn-primary btn-lg"><i class="bi bi-cart-plus me-2"></i>Add to Cart</button>
                </form>
                @endif
            @else
                <a href="{{ route('login') }}" class="btn btn-primary btn-lg mb-3"><i class="bi bi-person-circle me-2"></i>Login to Buy</a>
            @endauth

            <div class="border-top pt-3">
                <small class="text-muted">SKU: {{ $product->sku }}</small>
            </div>
        </div>
    </div>

    {{-- Description --}}
    <div class="row mt-4">
        <div class="col-lg-8">
            <div class="card mb-4">
                <div class="card-header"><h6 class="mb-0">Product Description</h6></div>
                <div class="card-body">
                    {!! nl2br(e($product->description)) !!}
                </div>
            </div>

            {{-- Reviews --}}
            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h6 class="mb-0"><i class="bi bi-chat-square-text me-2"></i>Customer Reviews</h6>
                </div>
                <div class="card-body">
                    @forelse($product->approvedReviews as $review)
                    <div class="border-bottom pb-3 mb-3">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <strong>{{ $review->user->name }}</strong>
                                <div class="star">{{ $review->stars }}</div>
                            </div>
                            <small class="text-muted">{{ $review->created_at->diffForHumans() }}</small>
                        </div>
                        @if($review->title)<p class="fw-semibold mt-1 mb-1">{{ $review->title }}</p>@endif
                        <p class="text-muted mb-0">{{ $review->body }}</p>
                    </div>
                    @empty
                        <p class="text-muted">No reviews yet. Be the first to review!</p>
                    @endforelse

                    {{-- Submit Review Form --}}
                    @auth
                    @if(!$userReview)
                    <h6 class="mt-4">Write a Review</h6>
                    <form method="POST" action="{{ route('shop.review', $product) }}">
                        @csrf
                        <div class="mb-2">
                            <label class="form-label">Rating</label>
                            <select name="rating" class="form-select" style="width:150px" required>
                                @for($r=5; $r>=1; $r--)
                                    <option value="{{ $r }}">{{ $r }} Star{{ $r>1?'s':'' }}</option>
                                @endfor
                            </select>
                        </div>
                        <div class="mb-2">
                            <input type="text" name="title" class="form-control" placeholder="Review title (optional)">
                        </div>
                        <div class="mb-2">
                            <textarea name="body" class="form-control" rows="3" placeholder="Share your experience..."></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">Submit Review</button>
                    </form>
                    @else
                    <div class="alert alert-info">You have already reviewed this product.</div>
                    @endif
                    @endauth
                </div>
            </div>
        </div>

        {{-- Related Products --}}
        <div class="col-lg-4">
            <h6 class="fw-bold mb-3">Related Products</h6>
            @foreach($related as $rel)
                @include('user.shop._product-card', ['product' => $rel])
                <div class="mb-3"></div>
            @endforeach
        </div>
    </div>
</div>
@endsection
