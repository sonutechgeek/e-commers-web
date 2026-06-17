@extends('layouts.admin')
@section('title', 'Order '.$order->order_number)

@section('content')
<div class="d-flex align-items-center gap-2 mb-3">
    <a href="{{ route('admin.orders.index') }}" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i></a>
    <h5 class="mb-0">Order #{{ $order->order_number }}</h5>
    <span class="{{ $order->status_badge_class }}">{{ ucfirst($order->status) }}</span>
</div>

<div class="row g-3">
    <div class="col-lg-8">
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Items</h6></div>
            <div class="card-body p-0">
                <table class="table align-middle mb-0">
                    <thead class="table-light"><tr><th>Product</th><th>Price</th><th>Qty</th><th>Total</th></tr></thead>
                    <tbody>
                    @foreach($order->items as $item)
                    <tr>
                        <td>{{ $item->product_name }}</td>
                        <td>₹{{ $item->price }}</td>
                        <td>{{ $item->quantity }}</td>
                        <td>₹{{ $item->total }}</td>
                    </tr>
                    @endforeach
                    </tbody>
                </table>
            </div>
        </div>

        {{-- Update Status --}}
        <div class="card">
            <div class="card-header"><h6 class="mb-0">Update Status</h6></div>
            <div class="card-body">
                <form method="POST" action="{{ route('admin.orders.update', $order) }}" class="d-flex gap-2">
                    @csrf @method('PUT')
                    <select name="status" class="form-select" style="max-width:200px">
                        @foreach(App\Models\Order::getStatuses() as $val => $label)
                        <option value="{{ $val }}" {{ $order->status === $val ? 'selected' : '' }}>{{ $label }}</option>
                        @endforeach
                    </select>
                    <button type="submit" class="btn btn-primary">Update</button>
                </form>
            </div>
        </div>
    </div>

    <div class="col-lg-4">
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Customer</h6></div>
            <div class="card-body">
                <p class="mb-1 fw-semibold">{{ $order->user->name }}</p>
                <p class="mb-1 text-muted">{{ $order->user->email }}</p>
            </div>
        </div>
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Financial Summary</h6></div>
            <div class="card-body">
                <div class="d-flex justify-content-between mb-1"><span>Subtotal</span><span>₹{{ $order->subtotal }}</span></div>
                <div class="d-flex justify-content-between mb-1"><span>Discount</span><span>-₹{{ $order->discount_amount }}</span></div>
                <div class="d-flex justify-content-between mb-1"><span>Shipping</span><span>₹{{ $order->shipping_amount }}</span></div>
                <hr>
                <div class="d-flex justify-content-between fw-bold"><span>Total</span><span>₹{{ $order->total_amount }}</span></div>
            </div>
        </div>
        <div class="card">
            <div class="card-header"><h6 class="mb-0">Shipping</h6></div>
            <div class="card-body">
                @php $addr = $order->shipping_address; @endphp
                <p class="mb-1">{{ $addr['name'] }}</p>
                <p class="mb-0 text-muted small">{{ $addr['address'] }}, {{ $addr['city'] }}, {{ $addr['country'] }}</p>
            </div>
        </div>
    </div>
</div>
@endsection
