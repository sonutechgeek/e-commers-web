@extends('layouts.app')
@section('title', 'My Dashboard')

@section('content')
<div class="container">
    <div class="row g-3 mb-4">
        <div class="col-12">
            <h4 class="fw-bold">Welcome back, {{ auth()->user()->name }}! 👋</h4>
        </div>
        @php
        $cards = [
            ['label'=>'My Orders',    'value'=>$stats['orders'],       'icon'=>'box-seam',       'color'=>'primary',   'link'=>route('user.orders.index')],
            ['label'=>'Total Spent',  'value'=>'₹'.number_format($stats['total_spent'],2), 'icon'=>'wallet2','color'=>'success','link'=>'#'],
            ['label'=>'Reviews',      'value'=>$stats['reviews'],      'icon'=>'star',           'color'=>'warning',   'link'=>'#'],
            ['label'=>'My Posts',     'value'=>$stats['posts'],        'icon'=>'journal-text',   'color'=>'info',      'link'=>route('user.posts.index')],
            ['label'=>'Cart Items',   'value'=>$stats['cart_items'],   'icon'=>'cart3',          'color'=>'secondary', 'link'=>route('cart.index')],
            ['label'=>'Notifications','value'=>$stats['notifications'],'icon'=>'bell',           'color'=>'danger',    'link'=>'#'],
        ];
        @endphp

        @foreach($cards as $card)
        <div class="col-6 col-md-2">
            <a href="{{ $card['link'] }}" class="text-decoration-none">
                <div class="card text-center p-3 h-100">
                    <i class="bi bi-{{ $card['icon'] }} fs-2 text-{{ $card['color'] }} mb-1"></i>
                    <div class="h4 mb-0 fw-bold">{{ $card['value'] }}</div>
                    <small class="text-muted">{{ $card['label'] }}</small>
                </div>
            </a>
        </div>
        @endforeach
    </div>

    <div class="row g-3">
        {{-- Recent Orders --}}
        <div class="col-lg-7">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h6 class="mb-0"><i class="bi bi-receipt me-2"></i>Recent Orders</h6>
                    <a href="{{ route('user.orders.index') }}" class="btn btn-sm btn-outline-primary">View All</a>
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead><tr><th>Order #</th><th>Items</th><th>Total</th><th>Status</th></tr></thead>
                        <tbody>
                        @forelse($recentOrders as $order)
                        <tr>
                            <td><a href="{{ route('user.orders.show', $order) }}" class="fw-bold text-decoration-none">{{ $order->order_number }}</a></td>
                            <td>{{ $order->item_count }}</td>
                            <td>₹{{ number_format($order->total_amount, 2) }}</td>
                            <td><span class="{{ $order->status_badge_class }}">{{ ucfirst($order->status) }}</span></td>
                        </tr>
                        @empty
                        <tr><td colspan="4" class="text-center text-muted py-4">No orders yet.</td></tr>
                        @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        {{-- Recent Posts --}}
        <div class="col-lg-5">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h6 class="mb-0"><i class="bi bi-journal me-2"></i>My Posts</h6>
                    <a href="{{ route('user.posts.create') }}" class="btn btn-sm btn-success"><i class="bi bi-plus"></i> New Post</a>
                </div>
                <div class="list-group list-group-flush">
                    @forelse($recentPosts as $post)
                    <div class="list-group-item">
                        <div class="d-flex justify-content-between">
                            <div>
                                <span class="fw-semibold">{{ Str::limit($post->title, 30) }}</span>
                                <div class="small text-muted">{{ $post->all_comments_count }} comments • {{ $post->created_at->diffForHumans() }}</div>
                            </div>
                            <span class="badge {{ $post->status === 'published' ? 'bg-success' : 'bg-warning text-dark' }}">{{ ucfirst($post->status) }}</span>
                        </div>
                    </div>
                    @empty
                    <div class="list-group-item text-center text-muted py-4">No posts yet. <a href="{{ route('user.posts.create') }}">Write one!</a></div>
                    @endforelse
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
