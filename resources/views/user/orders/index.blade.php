@extends('layouts.app')
@section('title', 'My Orders')

@section('content')
<div class="container">
    <h4 class="fw-bold mb-4"><i class="bi bi-box-seam"></i> My Orders</h4>

    @forelse($orders as $order)
    <div class="card mb-3">
        <div class="card-header d-flex justify-content-between align-items-center bg-light">
            <div>
                <strong>{{ $order->order_number }}</strong>
                <small class="text-muted ms-2">{{ $order->created_at->format('d M Y') }}</small>
            </div>
            <div class="d-flex align-items-center gap-2">
                <span class="{{ $order->status_badge_class }}">{{ ucfirst($order->status) }}</span>
                <a href="{{ route('user.orders.show', $order) }}" class="btn btn-sm btn-outline-primary">View Details</a>
            </div>
        </div>
        <div class="card-body">
            <div class="row align-items-center">
                <div class="col-md-6">
                    @foreach($order->items->take(3) as $item)
                    <div class="d-flex align-items-center gap-2 mb-1">
                        <img src="{{ $item->product->image_url }}" width="40" height="40" style="object-fit:cover;border-radius:6px" alt="{{ $item->product_name }}">
                        <div>
                            <span>{{ $item->product_name }}</span>
                            <small class="text-muted"> × {{ $item->quantity }}</small>
                        </div>
                    </div>
                    @endforeach
                    @if($order->items->count() > 3)
                        <small class="text-muted">+{{ $order->items->count() - 3 }} more items</small>
                    @endif
                </div>
                <div class="col-md-6 text-end">
                    <div class="h5 fw-bold mb-0">₹{{ number_format($order->total_amount, 2) }}</div>
                    <small class="text-muted">{{ $order->item_count }} items</small>
                    @if($order->status === 'pending')
                        <form method="POST" action="{{ route('user.orders.cancel', $order) }}" class="d-inline ms-2">
                            @csrf @method('PUT')
                            <button type="submit" class="btn btn-sm btn-outline-danger" onclick="return confirm('Cancel this order?')">
                                Cancel
                            </button>
                        </form>
                    @endif
                </div>
            </div>
        </div>
    </div>
    @empty
    <div class="text-center py-5">
        <i class="bi bi-bag-x fs-1 text-muted"></i>
        <p class="mt-3 text-muted">No orders yet.</p>
        <a href="{{ route('shop') }}" class="btn btn-primary">Start Shopping</a>
    </div>
    @endforelse

    {{ $orders->links() }}
</div>
@endsection
