<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * CONCEPT: Custom Middleware for role-based access control
 * Protects all /admin routes from non-admin users
 */
class AdminMiddleware
{
    public function handle(Request $request, Closure $next): Response
    {
        if (!auth()->check()) {
            return redirect()->route('login');
        }

        if (!auth()->user()->hasRole('admin')) {
            abort(403, 'Access denied. Admin only.');
        }

        return $next($request);
    }
}
