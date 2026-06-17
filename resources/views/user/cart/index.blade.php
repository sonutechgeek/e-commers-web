@extends('layouts.app')
@section('title', 'Shopping Cart')

@section('content')
<div class="container">
    <h4 class="fw-bold mb-4"><i class="bi bi-cart3"></i> Shopping Cart</h4>

    @if($items->isEmpty())
        <div class="text-center py-5">
            <i class="bi bi-cart-x fs-1 text-muted"></i>
            <h5 class="mt-3 text-muted">Your cart is empty</h5>
            <a href="{{ route('shop') }}" class="btn btn-primary mt-2">Continue Shopping</a>
        </div>
    @else
    <div class="row g-3">
        <div class="col-lg-8">
            <div class="card">
                <div class="card-body p-0">
                    <table class="table align-middle mb-0">
                        <thead class="table-light">
                            <tr><th>Product</th><th>Price</th><th>Quantity</th><th>Total</th><th></th></tr>
                        </thead>
                        <tbody>
                        @foreach($items as $item)
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-3">
                                    <img src="{{ $item->product->image_url }}" width="60" height="60" style="object-fit:cover;border-radius:8px">
                                    <div>
                                        <a href="{{ route('shop.show', $item->product) }}" class="text-decoration-none fw-bold text-dark">
                                            {{ $item->product->name }}
                                        </a>
                                        <div class="small text-muted">{{ $item->product->category->name }}</div>
                                    </div>
                                </div>
                            </td>
                            <td>₹{{ $item->product->current_price }}</td>
                            <td style="width:130px">
                                <form method="POST" action="{{ route('cart.update', $item->id) }}">
                                    @csrf @method('PUT')
                                    <div class="input-group input-group-sm">
                                        <button type="submit" name="quantity" value="{{ $item->quantity - 1 }}" class="btn btn-outline-secondary">-</button>
                                        <input type="number" name="quantity" value="{{ $item->quantity }}" min="1"
                                               max="{{ $item->product->stock_quantity }}" class="form-control text-center"
                                               onchange="this.form.submit()">
                                        <button type="submit" name="quantity" value="{{ $item->quantity + 1 }}" class="btn btn-outline-secondary">+</button>
                                    </div>
                                </form>
                            </td>
                            <td class="fw-bold">₹{{ number_format($item->line_total, 2) }}</td>
                            <td>
                                <form method="POST" action="{{ route('cart.remove', $item->id) }}">
                                    @csrf @method('DELETE')
                                    <button type="submit" class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                                </form>
                            </td>
                        </tr>
                        @endforeach
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="d-flex justify-content-between mt-3">
                <a href="{{ route('shop') }}" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Continue Shopping</a>
                <form method="POST" action="{{ route('cart.clear') }}">
                    @csrf @method('DELETE')
                    <button type="submit" class="btn btn-outline-danger" onclick="return confirm('Clear cart?')"><i class="bi bi-trash"></i> Clear Cart</button>
                </form>
            </div>
        </div>

        {{-- Order Summary --}}
        <div class="col-lg-4">
            <div class="card">
                <div class="card-header"><h6 class="mb-0">Order Summary</h6></div>
                <div class="card-body">
                    <div class="d-flex justify-content-between mb-2">
                        <span>Subtotal</span><strong>₹{{ number_format($subtotal, 2) }}</strong>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                        <span>Shipping</span>
                        <strong>{{ $shipping > 0 ? '₹'.$shipping : '<span class="text-success">FREE</span>' }}</strong>
                    </div>

                    @if(session('coupon'))
                    <div class="d-flex justify-content-between mb-2 text-success">
                        <span>Coupon ({{ session('coupon.code') }})</span>
                        <strong>-₹{{ session('coupon.discount') }}</strong>
                    </div>
                    @endif

                    <hr>
                    <div class="d-flex justify-content-between fw-bold fs-5">
                        <span>Total</span>
                        <span>₹{{ number_format($total - (session('coupon.discount') ?? 0), 2) }}</span>
                    </div>

                    {{-- Coupon Form --}}
                    @unless(session('coupon'))
                    <form method="POST" action="{{ route('cart.coupon') }}" class="mt-3">
                        @csrf
                        <div class="input-group">
                            <input type="text" name="coupon_code" class="form-control" placeholder="Coupon code" style="text-transform:uppercase">
                            <button type="submit" class="btn btn-outline-primary">Apply</button>
                        </div>
                    </form>
                    @endunless

                    <div class="d-grid mt-3">
                        <a href="{{ route('checkout') }}" class="btn btn-success btn-lg"><i class="bi bi-bag-check me-2"></i>Proceed to Checkout</a>
                    </div>
                    <small class="text-muted d-block mt-2 text-center">Free shipping on orders over ₹500</small>
                </div>
            </div>
        </div>
    </div>
    @endif
</div>
@endsection
