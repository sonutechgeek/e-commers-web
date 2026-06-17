@extends('layouts.app')
@section('title', 'Order '.$order->order_number)

@section('content')
<div class="container">
    <div class="d-flex align-items-center gap-2 mb-4">
        <a href="{{ route('user.orders.index') }}" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i></a>
        <h4 class="mb-0">Order #{{ $order->order_number }}</h4>
        <span class="{{ $order->status_badge_class }}">{{ ucfirst($order->status) }}</span>
    </div>

    <div class="row g-3">
        <div class="col-lg-8">
            <div class="card mb-3">
                <div class="card-header"><h6 class="mb-0">Order Items</h6></div>
                <div class="card-body p-0">
                    <table class="table align-middle mb-0">
                        <thead class="table-light"><tr><th>Product</th><th>Price</th><th>Qty</th><th>Total</th></tr></thead>
                        <tbody>
                        @foreach($order->items as $item)
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <img src="{{ $item->product->image_url }}" width="50" height="50" style="object-fit:cover;border-radius:6px">
                                    <a href="{{ route('shop.show', $item->product) }}" class="text-decoration-none">{{ $item->product_name }}</a>
                                </div>
                            </td>
                            <td>₹{{ $item->price }}</td>
                            <td>{{ $item->quantity }}</td>
                            <td class="fw-bold">₹{{ $item->total }}</td>
                        </tr>
                        @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card mb-3">
                <div class="card-header"><h6 class="mb-0">Order Summary</h6></div>
                <div class="card-body">
                    <div class="d-flex justify-content-between mb-1"><span>Subtotal</span><span>₹{{ $order->subtotal }}</span></div>
                    @if($order->discount_amount > 0)
                    <div class="d-flex justify-content-between mb-1 text-success"><span>Discount</span><span>-₹{{ $order->discount_amount }}</span></div>
                    @endif
                    <div class="d-flex justify-content-between mb-1"><span>Shipping</span><span>{{ $order->shipping_amount > 0 ? '₹'.$order->shipping_amount : 'FREE' }}</span></div>
                    <hr>
                    <div class="d-flex justify-content-between fw-bold fs-5"><span>Total</span><span>₹{{ $order->total_amount }}</span></div>
                    <div class="mt-2"><small class="text-muted">Payment: {{ strtoupper($order->payment_method) }} / {{ ucfirst($order->payment_status) }}</small></div>
                </div>
            </div>

            <div class="card">
                <div class="card-header"><h6 class="mb-0">Shipping Address</h6></div>
                <div class="card-body">
                    @php $addr = $order->shipping_address; @endphp
                    <p class="mb-1 fw-semibold">{{ $addr['name'] }}</p>
                    <p class="mb-1 text-muted">{{ $addr['address'] }}</p>
                    <p class="mb-1 text-muted">{{ $addr['city'] }}, {{ $addr['country'] }}</p>
                    <p class="mb-0 text-muted">{{ $addr['phone'] }}</p>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
