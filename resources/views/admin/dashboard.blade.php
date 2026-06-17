@extends('layouts.admin')
@section('title', 'Dashboard')

@section('content')
{{-- CONCEPT: @foreach, @if Blade directives --}}
{{-- CONCEPT: Blade {{ }} for escaped output, {!! !!} for raw HTML --}}

{{-- Stats Row --}}
<div class="row g-3 mb-4">
    @php
    $cards = [
        ['label'=>'Users',      'value'=>$stats['users'],    'icon'=>'people',         'color'=>'primary'],
        ['label'=>'Products',   'value'=>$stats['products'], 'icon'=>'box-seam',       'color'=>'success'],
        ['label'=>'Orders',     'value'=>$stats['orders'],   'icon'=>'receipt',        'color'=>'warning'],
        ['label'=>'Revenue',    'value'=>'₹'.number_format($stats['revenue'],2), 'icon'=>'currency-rupee','color'=>'info'],
        ['label'=>'Posts',      'value'=>$stats['posts'],    'icon'=>'journal-text',   'color'=>'secondary'],
        ['label'=>'Reviews',    'value'=>$stats['reviews'],  'icon'=>'star',           'color'=>'danger'],
        ['label'=>'Low Stock',  'value'=>$stats['low_stock'],'icon'=>'exclamation-triangle','color'=>'warning'],
        ['label'=>'Categories', 'value'=>$stats['categories'],'icon'=>'tags',          'color'=>'dark'],
    ];
    @endphp

    @foreach($cards as $card)
    <div class="col-6 col-md-3">
        <div class="card stat-card h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="icon-box bg-{{ $card['color'] }} bg-opacity-10 text-{{ $card['color'] }}">
                    <i class="bi bi-{{ $card['icon'] }}"></i>
                </div>
                <div>
                    <div class="h4 mb-0 fw-bold">{{ $card['value'] }}</div>
                    <small class="text-muted">{{ $card['label'] }}</small>
                </div>
            </div>
        </div>
    </div>
    @endforeach
</div>

<div class="row g-3">
    {{-- Recent Orders --}}
    <div class="col-lg-8">
        <div class="card h-100">
            <div class="card-header bg-transparent d-flex justify-content-between align-items-center">
                <h6 class="mb-0"><i class="bi bi-receipt me-2"></i>Recent Orders</h6>
                <a href="{{ route('admin.orders.index') }}" class="btn btn-sm btn-outline-primary">View All</a>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead><tr>
                            <th>Order #</th><th>Customer</th><th>Total</th><th>Status</th><th>Date</th>
                        </tr></thead>
                        <tbody>
                        @forelse($recentOrders as $order)
                            <tr>
                                <td><a href="{{ route('admin.orders.show', $order) }}" class="text-decoration-none fw-bold">{{ $order->order_number }}</a></td>
                                <td>{{ $order->user->name }}</td>
                                <td>₹{{ number_format($order->total_amount, 2) }}</td>
                                <td><span class="{{ $order->status_badge_class }}">{{ ucfirst($order->status) }}</span></td>
                                <td class="text-muted">{{ $order->created_at->diffForHumans() }}</td>
                            </tr>
                        @empty
                            <tr><td colspan="5" class="text-center text-muted py-4">No orders yet.</td></tr>
                        @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    {{-- Top Products --}}
    <div class="col-lg-4">
        <div class="card mb-3">
            <div class="card-header bg-transparent">
                <h6 class="mb-0"><i class="bi bi-trophy me-2"></i>Top Products</h6>
            </div>
            <div class="list-group list-group-flush">
                @forelse($topProducts as $i => $product)
                    <div class="list-group-item d-flex justify-content-between align-items-center">
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge bg-primary rounded-circle">{{ $i+1 }}</span>
                            <small>{{ Str::limit($product->name, 25) }}</small>
                        </div>
                        <small class="text-muted">{{ $product->order_items_count }} sold</small>
                    </div>
                @empty
                    <div class="list-group-item text-muted text-center">No data yet.</div>
                @endforelse
            </div>
        </div>

        {{-- Order Status Chart (simple) --}}
        <div class="card">
            <div class="card-header bg-transparent">
                <h6 class="mb-0"><i class="bi bi-pie-chart me-2"></i>Order Status</h6>
            </div>
            <div class="card-body">
                @foreach(App\Models\Order::getStatuses() as $status => $label)
                    @php $count = $orderStatusCounts[$status] ?? 0; @endphp
                    <div class="d-flex justify-content-between mb-1">
                        <small>{{ $label }}</small>
                        <span class="badge bg-secondary">{{ $count }}</span>
                    </div>
                    <div class="progress mb-2" style="height:6px">
                        <div class="progress-bar" style="width:{{ $stats['orders'] ? ($count / $stats['orders'] * 100) : 0 }}%"></div>
                    </div>
                @endforeach
            </div>
        </div>
    </div>
</div>

{{-- Recent Users --}}
<div class="card mt-3">
    <div class="card-header bg-transparent d-flex justify-content-between align-items-center">
        <h6 class="mb-0"><i class="bi bi-people me-2"></i>Recent Users</h6>
        <a href="{{ route('admin.users.index') }}" class="btn btn-sm btn-outline-primary">View All</a>
    </div>
    <div class="card-body">
        <div class="row g-3">
            @foreach($recentUsers as $user)
            <div class="col-md-2 text-center">
                <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center mx-auto mb-1" style="width:48px;height:48px;font-size:1.2rem">
                    {{ strtoupper(substr($user->name, 0, 1)) }}
                </div>
                <small class="d-block fw-bold">{{ Str::limit($user->name, 12) }}</small>
                <small class="text-muted">{{ $user->created_at->diffForHumans() }}</small>
            </div>
            @endforeach
        </div>
    </div>
</div>
@endsection
