<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    {{-- SEO: Primary meta tags --}}
    <title>@yield('title', 'ShopZone') — @yield('title_suffix', 'India\'s Trusted Online Store')</title>
    <meta name="description" content="@yield('meta_description', 'Shop the latest products at ShopZone — India\'s trusted online store with best prices, fast delivery and easy returns.')">
    <meta name="keywords" content="@yield('meta_keywords', 'online shopping, buy products, best prices, India')">
    <meta name="robots" content="@yield('robots', 'index, follow')">

    {{-- SEO: Canonical URL (prevents duplicate content penalties) --}}
    <link rel="canonical" href="{{ url()->current() }}">

    {{-- SEO: Open Graph (Facebook, WhatsApp, LinkedIn previews) --}}
    <meta property="og:type" content="website">
    <meta property="og:site_name" content="{{ config('app.name') }}">
    <meta property="og:title" content="@yield('og_title', config('app.name').' — India\'s Trusted Online Store')">
    <meta property="og:description" content="@yield('og_description', 'Shop the latest products at best prices with fast delivery.')">
    <meta property="og:url" content="{{ url()->current() }}">
    <meta property="og:image" content="@yield('og_image', asset('images/og-default.png'))">

    {{-- SEO: Twitter Card --}}
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="@yield('og_title', config('app.name'))">
    <meta name="twitter:description" content="@yield('og_description', 'Shop the latest products at best prices.')">

    {{-- Favicon --}}
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🛍️</text></svg>">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary: #e63946;
            --primary-dark: #c1121f;
            --accent: #f4a261;
            --dark: #1d1d1d;
            --text-muted: #6c757d;
        }
        html, body { height: 100%; }
        body { background: #f5f5f5; display: flex; flex-direction: column; min-height: 100vh; font-family: 'Segoe UI', system-ui, sans-serif; }
        main { flex: 1; }

        /* Top promo bar */
        .promo-bar { background: var(--dark); color: #fff; font-size: .8rem; padding: 6px 0; }
        .promo-bar a { color: #ffd166; text-decoration: none; }

        /* Navbar */
        .main-nav { background: var(--primary); box-shadow: 0 2px 8px rgba(0,0,0,.15); }
        .navbar-brand { font-weight: 800; font-size: 1.6rem; color: #fff !important; letter-spacing: -0.5px; }
        .navbar-brand span { color: #ffd166; }
        .search-bar { max-width: 480px; width: 100%; }
        .search-bar .form-control { border-radius: 25px 0 0 25px; border: none; padding: .5rem 1.2rem; }
        .search-bar .btn { border-radius: 0 25px 25px 0; background: #ffd166; border: none; color: var(--dark); font-weight: 600; }
        .search-bar .btn:hover { background: #ffc300; }
        .nav-icon { color: rgba(255,255,255,.9); font-size: 1.4rem; position: relative; }
        .nav-icon:hover { color: #fff; }
        .cart-badge { position: absolute; top: -6px; right: -8px; background: #ffd166; color: var(--dark); font-size: 10px; font-weight: 700; border-radius: 50%; width: 18px; height: 18px; display: flex; align-items: center; justify-content: center; }

        /* Category bar */
        .cat-bar { background: var(--primary-dark); }
        .cat-bar .nav-link { color: rgba(255,255,255,.85); font-size: .88rem; padding: .4rem .9rem; }
        .cat-bar .nav-link:hover, .cat-bar .nav-link.active { color: #fff; background: rgba(255,255,255,.15); border-radius: 4px; }

        /* Cards */
        .card { border: none; border-radius: 10px; box-shadow: 0 1px 4px rgba(0,0,0,.07); transition: box-shadow .2s; }
        .card:hover { box-shadow: 0 4px 16px rgba(0,0,0,.12); }
        .product-card img { height: 200px; object-fit: cover; border-radius: 10px 10px 0 0; }
        .product-card:hover { transform: translateY(-3px); }

        /* Badges */
        .badge-sale { background: var(--primary); }
        .star { color: #ffc107; }

        /* Footer */
        footer { background: var(--dark); color: #adb5bd; }
        footer h6 { color: #fff; font-weight: 600; margin-bottom: 1rem; }
        footer a { color: #adb5bd; text-decoration: none; font-size: .9rem; }
        footer a:hover { color: #fff; }
        .footer-bottom { background: #111; font-size: .82rem; }

        /* Alerts */
        .flash-alert { border-radius: 0; border: none; border-left: 4px solid; }
    </style>
    @stack('styles')
</head>
<body>

{{-- Promo Bar --}}
<div class="promo-bar d-none d-md-block">
    <div class="container d-flex justify-content-between">
        <span><i class="bi bi-truck me-1"></i> Free shipping on orders above ₹999</span>
        <span>
            <i class="bi bi-telephone me-1"></i> +91-1800-000-0000 &nbsp;|&nbsp;
            <i class="bi bi-envelope me-1"></i> support@shopzone.in
        </span>
    </div>
</div>

{{-- Main Navbar --}}
<nav class="main-nav navbar navbar-expand-lg sticky-top">
    <div class="container gap-3">
        <a class="navbar-brand" href="{{ route('home') }}">
            Shop<span>Zone</span>
        </a>

        {{-- Search Bar --}}
        <form class="search-bar d-none d-lg-flex" action="{{ route('shop') }}" method="GET">
            <input type="text" name="search" class="form-control" placeholder="Search products, brands and more..."
                   value="{{ request('search') }}" autocomplete="off">
            <button type="submit" class="btn"><i class="bi bi-search"></i></button>
        </form>

        {{-- Right Icons --}}
        <div class="d-flex align-items-center gap-3 ms-auto">
            @auth
                {{-- Cart --}}
                <a href="{{ route('cart.index') }}" class="nav-icon">
                    <i class="bi bi-cart3"></i>
                    @if(isset($cartCount) && $cartCount > 0)
                        <span class="cart-badge">{{ $cartCount }}</span>
                    @endif
                </a>

                {{-- User dropdown --}}
                <div class="dropdown">
                    <a href="#" class="nav-icon dropdown-toggle text-decoration-none" data-bs-toggle="dropdown">
                        <i class="bi bi-person-circle"></i>
                        <span class="d-none d-lg-inline text-white ms-1" style="font-size:.9rem">{{ Str::limit(auth()->user()->name, 12) }}</span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2">
                        <li class="px-3 py-2 border-bottom">
                            <div class="fw-bold">{{ auth()->user()->name }}</div>
                            <small class="text-muted">{{ auth()->user()->email }}</small>
                        </li>
                        <li><a class="dropdown-item" href="{{ route('user.dashboard') }}"><i class="bi bi-speedometer2 me-2 text-primary"></i>Dashboard</a></li>
                        <li><a class="dropdown-item" href="{{ route('user.orders.index') }}"><i class="bi bi-box-seam me-2 text-success"></i>My Orders</a></li>
                        <li><a class="dropdown-item" href="{{ route('user.posts.index') }}"><i class="bi bi-pen me-2 text-info"></i>My Posts</a></li>
                        <li><a class="dropdown-item" href="{{ route('user.profile.edit') }}"><i class="bi bi-person-gear me-2 text-warning"></i>Profile</a></li>
                        @can('access-admin')
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="{{ route('admin.dashboard') }}"><i class="bi bi-shield-lock me-2"></i>Admin Panel</a></li>
                        @endcan
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <form method="POST" action="{{ route('logout') }}">
                                @csrf
                                <button type="submit" class="dropdown-item"><i class="bi bi-box-arrow-right me-2"></i>Logout</button>
                            </form>
                        </li>
                    </ul>
                </div>
            @else
                <a href="{{ route('login') }}" class="btn btn-outline-light btn-sm">Login</a>
                <a href="{{ route('register') }}" class="btn btn-warning btn-sm text-dark fw-semibold">Register</a>
            @endauth
        </div>
    </div>
</nav>

{{-- Category Bar --}}
<div class="cat-bar d-none d-lg-block">
    <div class="container">
        <ul class="nav">
            <li class="nav-item">
                <a class="nav-link {{ request()->routeIs('home') ? 'active' : '' }}" href="{{ route('home') }}">
                    <i class="bi bi-grid me-1"></i> All Products
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link {{ request()->routeIs('blog.*') ? 'active' : '' }}" href="{{ route('blog.index') }}">
                    <i class="bi bi-journal-text me-1"></i> Blog
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="{{ route('shop') }}?on_sale=1">
                    <i class="bi bi-tag me-1"></i> Sale
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="{{ route('shop') }}?sort=rating">
                    <i class="bi bi-star me-1"></i> Top Rated
                </a>
            </li>
            @auth
            <li class="nav-item ms-auto">
                <a class="nav-link" href="{{ route('user.orders.index') }}">
                    <i class="bi bi-box-seam me-1"></i> My Orders
                </a>
            </li>
            @endauth
        </ul>
    </div>
</div>

{{-- Mobile Search --}}
<div class="d-lg-none bg-white py-2 px-3 border-bottom">
    <form action="{{ route('shop') }}" method="GET" class="search-bar d-flex w-100">
        <input type="text" name="search" class="form-control form-control-sm" placeholder="Search products..."
               value="{{ request('search') }}">
        <button type="submit" class="btn btn-sm"><i class="bi bi-search"></i></button>
    </form>
</div>

{{-- Flash Messages --}}
@foreach(['success' => ['success','check-circle'], 'error' => ['danger','x-circle'], 'warning' => ['warning','exclamation-triangle'], 'info' => ['info','info-circle']] as $type => [$class, $icon])
    @if(session($type))
        <div class="alert alert-{{ $class }} flash-alert alert-dismissible fade show mb-0 rounded-0" role="alert">
            <div class="container"><i class="bi bi-{{ $icon }} me-2"></i>{{ session($type) }}</div>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif
@endforeach

@if($errors->any())
    <div class="alert alert-danger flash-alert alert-dismissible fade show mb-0 rounded-0">
        <div class="container">
            <i class="bi bi-exclamation-triangle me-2"></i>
            @foreach($errors->all() as $e)<div>{{ $e }}</div>@endforeach
        </div>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
@endif

<main class="py-4">
    @yield('content')
</main>

<footer class="pt-5 pb-3 mt-5">
    <div class="container">
        <div class="row g-4">
            {{-- Brand --}}
            <div class="col-lg-3 col-md-6">
                <h4 class="text-white fw-bold mb-1">Shop<span style="color:#ffd166">Zone</span></h4>
                <p class="small mb-3">India's trusted online shopping destination. Best prices, fast delivery, easy returns.</p>
                <div class="d-flex gap-2">
                    <a href="#" class="btn btn-sm btn-outline-secondary rounded-circle p-1 px-2"><i class="bi bi-facebook"></i></a>
                    <a href="#" class="btn btn-sm btn-outline-secondary rounded-circle p-1 px-2"><i class="bi bi-instagram"></i></a>
                    <a href="#" class="btn btn-sm btn-outline-secondary rounded-circle p-1 px-2"><i class="bi bi-twitter-x"></i></a>
                    <a href="#" class="btn btn-sm btn-outline-secondary rounded-circle p-1 px-2"><i class="bi bi-youtube"></i></a>
                </div>
            </div>

            {{-- Quick Links --}}
            <div class="col-lg-2 col-md-6">
                <h6>Quick Links</h6>
                <ul class="list-unstyled">
                    <li class="mb-1"><a href="{{ route('home') }}">Home</a></li>
                    <li class="mb-1"><a href="{{ route('shop') }}">Shop</a></li>
                    <li class="mb-1"><a href="{{ route('blog.index') }}">Blog</a></li>
                    <li class="mb-1"><a href="{{ route('shop') }}?on_sale=1">Sale Items</a></li>
                    <li class="mb-1"><a href="{{ route('shop') }}?sort=rating">Top Rated</a></li>
                </ul>
            </div>

            {{-- Customer Service --}}
            <div class="col-lg-2 col-md-6">
                <h6>Customer Service</h6>
                <ul class="list-unstyled">
                    @auth
                    <li class="mb-1"><a href="{{ route('user.orders.index') }}">My Orders</a></li>
                    <li class="mb-1"><a href="{{ route('user.profile.edit') }}">My Account</a></li>
                    @else
                    <li class="mb-1"><a href="{{ route('login') }}">Login</a></li>
                    <li class="mb-1"><a href="{{ route('register') }}">Register</a></li>
                    @endauth
                    <li class="mb-1"><a href="#">Return Policy</a></li>
                    <li class="mb-1"><a href="#">Shipping Info</a></li>
                    <li class="mb-1"><a href="#">FAQ</a></li>
                </ul>
            </div>

            {{-- Contact --}}
            <div class="col-lg-2 col-md-6">
                <h6>Contact Us</h6>
                <ul class="list-unstyled small">
                    <li class="mb-2"><i class="bi bi-geo-alt me-2 text-warning"></i>123, MG Road, Mumbai - 400001</li>
                    <li class="mb-2"><i class="bi bi-telephone me-2 text-warning"></i>+91-1800-000-0000</li>
                    <li class="mb-2"><i class="bi bi-envelope me-2 text-warning"></i>support@shopzone.in</li>
                    <li class="mb-2"><i class="bi bi-clock me-2 text-warning"></i>Mon–Sat: 9am – 6pm</li>
                </ul>
            </div>

            {{-- Newsletter --}}
            <div class="col-lg-3">
                <h6>Newsletter</h6>
                <p class="small">Get exclusive deals and offers right in your inbox.</p>
                <form class="d-flex gap-2" onsubmit="event.preventDefault();this.innerHTML='<span class=\'text-warning small\'>✓ Subscribed!</span>'">
                    <input type="email" class="form-control form-control-sm bg-secondary border-0 text-white"
                           placeholder="your@email.com" style="color:#fff!important">
                    <button type="submit" class="btn btn-warning btn-sm text-dark fw-semibold">Join</button>
                </form>
                <div class="mt-3 d-flex gap-2 flex-wrap">
                    <img src="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='60' height='24'><rect width='60' height='24' rx='4' fill='%23333'/><text x='50%25' y='16' font-size='9' fill='%23fff' text-anchor='middle' font-family='Arial'>VISA</text></svg>" alt="Visa">
                    <img src="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='60' height='24'><rect width='60' height='24' rx='4' fill='%23333'/><text x='50%25' y='16' font-size='9' fill='%23fff' text-anchor='middle' font-family='Arial'>UPI</text></svg>" alt="UPI">
                    <img src="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='60' height='24'><rect width='60' height='24' rx='4' fill='%23333'/><text x='50%25' y='16' font-size='9' fill='%23fff' text-anchor='middle' font-family='Arial'>COD</text></svg>" alt="COD">
                </div>
            </div>
        </div>

        <hr class="border-secondary mt-4">

        <div class="footer-bottom py-3 text-center small text-muted">
            <p class="mb-0">© {{ date('Y') }} ShopZone. All rights reserved. &nbsp;|&nbsp;
               <a href="#" class="text-muted">Privacy Policy</a> &nbsp;|&nbsp;
               <a href="#" class="text-muted">Terms of Service</a> &nbsp;|&nbsp;
               <a href="#" class="text-muted">Sitemap</a>
            </p>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
@stack('scripts')
</body>
</html>
