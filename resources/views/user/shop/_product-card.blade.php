{{-- CONCEPT: Blade Partials / Includes - reusable view components --}}
<div class="card product-card h-100">
    <div class="position-relative">
        <a href="{{ route('shop.show', $product) }}">
            <img src="{{ $product->image_url }}" class="card-img-top" alt="{{ $product->name }}">
        </a>
        @if($product->is_on_sale)
            <span class="badge bg-danger position-absolute top-0 start-0 m-2">-{{ $product->discount_percentage }}%</span>
        @endif
        @if($product->is_featured)
            <span class="badge bg-warning text-dark position-absolute top-0 end-0 m-2"><i class="bi bi-star-fill"></i></span>
        @endif
        @if(!$product->is_in_stock)
            <div class="position-absolute top-0 start-0 w-100 h-100 d-flex align-items-center justify-content-center"
                 style="background:rgba(0,0,0,.4);border-radius:12px 12px 0 0">
                <span class="badge bg-dark fs-6">Out of Stock</span>
            </div>
        @endif
    </div>
    <div class="card-body d-flex flex-column">
        <small class="text-muted">{{ $product->category->name }}</small>
        <h6 class="card-title mb-1">
            <a href="{{ route('shop.show', $product) }}" class="text-decoration-none text-dark">
                {{ Str::limit($product->name, 40) }}
            </a>
        </h6>
        @if(isset($product->approved_reviews_avg_rating))
        <div class="mb-1">
            @for($s=1; $s<=5; $s++)
                <i class="bi bi-star{{ $s <= round($product->approved_reviews_avg_rating) ? '-fill' : '' }} star" style="font-size:.75rem"></i>
            @endfor
            <small class="text-muted">({{ $product->approved_reviews_count ?? 0 }})</small>
        </div>
        @endif
        <div class="mt-auto">
            @if($product->is_on_sale)
                <span class="text-decoration-line-through text-muted small">₹{{ $product->price }}</span>
                <span class="fw-bold text-success ms-1">₹{{ $product->sale_price }}</span>
            @else
                <span class="fw-bold">₹{{ $product->price }}</span>
            @endif
            @auth
            @if($product->is_in_stock)
            <form method="POST" action="{{ route('cart.add', $product) }}" class="d-inline ms-2">
                @csrf
                <button type="submit" class="btn btn-sm btn-primary"><i class="bi bi-cart-plus"></i></button>
            </form>
            @endif
            @else
            <a href="{{ route('login') }}" class="btn btn-sm btn-outline-primary ms-2"><i class="bi bi-cart-plus"></i></a>
            @endauth
        </div>
    </div>
</div>
