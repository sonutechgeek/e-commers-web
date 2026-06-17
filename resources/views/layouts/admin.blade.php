<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>Admin — @yield('title', 'Dashboard') | ShopZone</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root { --sidebar-width: 250px; }
        body { background: #f0f2f5; }
        #sidebar { width: var(--sidebar-width); min-height: 100vh; background: #1e293b; position: fixed; left: 0; top: 0; overflow-y: auto; z-index: 100; }
        #sidebar .brand { color: #fbbf24; font-weight: 700; font-size: 1.2rem; }
        #sidebar .nav-link { color: #94a3b8; padding: .6rem 1.2rem; border-radius: 8px; margin: 2px 8px; transition: .15s; }
        #sidebar .nav-link:hover, #sidebar .nav-link.active { background: #334155; color: #f1f5f9; }
        #sidebar .nav-link i { width: 20px; }
        #content { margin-left: var(--sidebar-width); }
        .stat-card { border-radius: 12px; border: none; }
        .stat-card .icon-box { width: 50px; height: 50px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 1.4rem; }
        .table th { background: #f8fafc; font-size: .85rem; text-transform: uppercase; letter-spacing: .5px; }
        .card { border: none; border-radius: 12px; box-shadow: 0 1px 4px rgba(0,0,0,.07); }
        @media(max-width:768px){ #sidebar{ width:0; } #content{ margin-left:0; } }
    </style>
    @stack('styles')
</head>
<body>

<div id="sidebar" class="d-flex flex-column py-3">
    <div class="brand px-3 mb-3 d-flex align-items-center gap-2">
        <i class="bi bi-shield-check fs-4"></i>
        <span>Shop<span style="color:#fbbf24">Zone</span> Admin</span>
    </div>
    <hr class="border-secondary mx-3 mt-0">
    <nav class="nav flex-column">
        <a class="nav-link {{ request()->routeIs('admin.dashboard') ? 'active' : '' }}" href="{{ route('admin.dashboard') }}">
            <i class="bi bi-speedometer2"></i> Dashboard
        </a>
        <div class="px-3 py-1 text-uppercase text-secondary" style="font-size:.7rem;letter-spacing:1px">Catalog</div>
        <a class="nav-link {{ request()->routeIs('admin.products.*') ? 'active' : '' }}" href="{{ route('admin.products.index') }}">
            <i class="bi bi-box-seam"></i> Products
        </a>
        <a class="nav-link {{ request()->routeIs('admin.categories.*') ? 'active' : '' }}" href="{{ route('admin.categories.index') }}">
            <i class="bi bi-tags"></i> Categories
        </a>
        <div class="px-3 py-1 text-uppercase text-secondary" style="font-size:.7rem;letter-spacing:1px">Content</div>
        <a class="nav-link {{ request()->routeIs('admin.posts.*') ? 'active' : '' }}" href="{{ route('admin.posts.index') }}">
            <i class="bi bi-journal-text"></i> Posts
        </a>
        <div class="px-3 py-1 text-uppercase text-secondary" style="font-size:.7rem;letter-spacing:1px">Orders</div>
        <a class="nav-link {{ request()->routeIs('admin.orders.*') ? 'active' : '' }}" href="{{ route('admin.orders.index') }}">
            <i class="bi bi-receipt"></i> Orders
        </a>
        <a class="nav-link {{ request()->routeIs('admin.coupons.*') ? 'active' : '' }}" href="{{ route('admin.coupons.index') }}">
            <i class="bi bi-ticket-perforated"></i> Coupons
        </a>
        <div class="px-3 py-1 text-uppercase text-secondary" style="font-size:.7rem;letter-spacing:1px">Users</div>
        <a class="nav-link {{ request()->routeIs('admin.users.*') ? 'active' : '' }}" href="{{ route('admin.users.index') }}">
            <i class="bi bi-people"></i> Users
        </a>
        <hr class="border-secondary mx-3">
        <a class="nav-link" href="{{ route('home') }}" target="_blank">
            <i class="bi bi-box-arrow-up-right"></i> View Site
        </a>
        <form method="POST" action="{{ route('logout') }}" class="px-2 mt-1">
            @csrf
            <button type="submit" class="nav-link btn btn-link text-start w-100 text-danger">
                <i class="bi bi-box-arrow-right"></i> Logout
            </button>
        </form>
    </nav>
</div>

<div id="content">
    <div class="bg-white border-bottom px-4 py-2 d-flex justify-content-between align-items-center shadow-sm">
        <h6 class="mb-0 text-muted">@yield('title', 'Dashboard')</h6>
        <div class="d-flex align-items-center gap-2">
            <span class="badge bg-success">Admin</span>
            <small class="text-muted">{{ auth()->user()->name }}</small>
        </div>
    </div>

    @foreach(['success' => 'success', 'error' => 'danger'] as $type => $class)
        @if(session($type))
            <div class="alert alert-{{ $class }} alert-dismissible fade show mx-4 mt-3 mb-0">
                {{ session($type) }}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        @endif
    @endforeach

    @if($errors->any())
        <div class="alert alert-danger alert-dismissible fade show mx-4 mt-3 mb-0">
            <ul class="mb-0">@foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach</ul>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    <div class="p-4">
        @yield('content')
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
@stack('scripts')
</body>
</html>
