@extends('layouts.app')
@section('title', 'Checkout')

@section('content')
<div class="container">
    <h4 class="fw-bold mb-4"><i class="bi bi-bag-check"></i> Checkout</h4>

    <form method="POST" action="{{ route('checkout.store') }}">
        @csrf
        <div class="row g-4">
            {{-- Shipping Address --}}
            <div class="col-lg-7">
                <div class="card mb-3">
                    <div class="card-header"><h6 class="mb-0"><i class="bi bi-geo-alt me-2"></i>Shipping Address</h6></div>
                    <div class="card-body">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label fw-semibold">Full Name <span class="text-danger">*</span></label>
                                <input type="text" name="shipping_name" class="form-control @error('shipping_name') is-invalid @enderror"
                                       value="{{ old('shipping_name', $profile?->user?->name ?? auth()->user()->name) }}" required>
                                @error('shipping_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-semibold">Address <span class="text-danger">*</span></label>
                                <input type="text" name="shipping_address" class="form-control @error('shipping_address') is-invalid @enderror"
                                       value="{{ old('shipping_address', $profile?->address) }}" required>
                                @error('shipping_address')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">City <span class="text-danger">*</span></label>
                                <input type="text" name="shipping_city" class="form-control @error('shipping_city') is-invalid @enderror"
                                       value="{{ old('shipping_city', $profile?->city) }}" required>
                                @error('shipping_city')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Country <span class="text-danger">*</span></label>
                                <input type="text" name="shipping_country" class="form-control @error('shipping_country') is-invalid @enderror"
                                       value="{{ old('shipping_country', $profile?->country ?? 'India') }}" required>
                                @error('shipping_country')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">ZIP Code <span class="text-danger">*</span></label>
                                <input type="text" name="shipping_zip" class="form-control @error('shipping_zip') is-invalid @enderror"
                                       value="{{ old('shipping_zip') }}" required>
                                @error('shipping_zip')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Phone <span class="text-danger">*</span></label>
                                <input type="text" name="shipping_phone" class="form-control @error('shipping_phone') is-invalid @enderror"
                                       value="{{ old('shipping_phone', auth()->user()->phone) }}" required>
                                @error('shipping_phone')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header"><h6 class="mb-0"><i class="bi bi-credit-card me-2"></i>Payment Method</h6></div>
                    <div class="card-body">
                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="payment_method" value="cod" id="cod" checked>
                            <label class="form-check-label" for="cod"><i class="bi bi-cash-coin me-1"></i> Cash on Delivery</label>
                        </div>
                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="payment_method" value="card" id="card">
                            <label class="form-check-label" for="card"><i class="bi bi-credit-card me-1"></i> Credit/Debit Card</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="payment_method" value="upi" id="upi">
                            <label class="form-check-label" for="upi"><i class="bi bi-phone me-1"></i> UPI</label>
                        </div>
                        <div class="mt-3">
                            <label class="form-label">Order Notes (Optional)</label>
                            <textarea name="notes" class="form-control" rows="2" placeholder="Special instructions...">{{ old('notes') }}</textarea>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Order Summary --}}
            <div class="col-lg-5">
                <div class="card">
                    <div class="card-header"><h6 class="mb-0"><i class="bi bi-receipt me-2"></i>Order Summary</h6></div>
                    <div class="card-body">
                        @foreach($items as $item)
                        <div class="d-flex justify-content-between mb-2">
                            <div>
                                <span class="fw-semibold">{{ Str::limit($item->product->name, 25) }}</span>
                                <small class="text-muted d-block">× {{ $item->quantity }}</small>
                            </div>
                            <span>₹{{ number_format($item->line_total, 2) }}</span>
                        </div>
                        @endforeach
                        <hr>
                        <div class="d-flex justify-content-between mb-1">
                            <span>Subtotal</span><span>₹{{ number_format($subtotal, 2) }}</span>
                        </div>
                        @if($discount > 0)
                        <div class="d-flex justify-content-between mb-1 text-success">
                            <span>Coupon ({{ $coupon['code'] }})</span><span>-₹{{ number_format($discount, 2) }}</span>
                        </div>
                        @endif
                        <div class="d-flex justify-content-between mb-1">
                            <span>Shipping</span>
                            <span>{{ $shipping > 0 ? '₹'.$shipping : 'FREE' }}</span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between fw-bold fs-5">
                            <span>Total</span><span>₹{{ number_format($total, 2) }}</span>
                        </div>
                        <div class="d-grid mt-3">
                            <button type="submit" class="btn btn-success btn-lg">
                                <i class="bi bi-check-circle me-2"></i>Place Order
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>
@endsection
