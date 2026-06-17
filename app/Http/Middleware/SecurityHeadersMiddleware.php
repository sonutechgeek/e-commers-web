<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * SECURITY: Adds HTTP security headers to every response.
 *
 * These headers tell the browser how to behave to protect users from common
 * web attacks like XSS, clickjacking, MIME sniffing, and data leaking.
 */
class SecurityHeadersMiddleware
{
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        // Prevent browsers from loading your site inside an <iframe> (clickjacking)
        $response->headers->set('X-Frame-Options', 'SAMEORIGIN');

        // Stop browsers from guessing content type (MIME sniffing attack)
        $response->headers->set('X-Content-Type-Options', 'nosniff');

        // Force XSS filter in older browsers
        $response->headers->set('X-XSS-Protection', '1; mode=block');

        // Control what info is sent in the Referer header when navigating away
        $response->headers->set('Referrer-Policy', 'strict-origin-when-cross-origin');

        // Control which browser APIs are allowed (no camera/mic/location by default)
        $response->headers->set('Permissions-Policy', 'camera=(), microphone=(), geolocation=(), payment=()');

        // Content Security Policy: restrict sources for scripts, styles, images, fonts
        // 'unsafe-inline' is allowed here for Bootstrap inline styles — tighten in production
        $response->headers->set('Content-Security-Policy',
            "default-src 'self'; " .
            "script-src 'self' https://cdn.jsdelivr.net 'unsafe-inline'; " .
            "style-src 'self' https://cdn.jsdelivr.net 'unsafe-inline'; " .
            "font-src 'self' https://cdn.jsdelivr.net; " .
            "img-src 'self' data: https://picsum.photos https://fastly.picsum.photos; " .
            "connect-src 'self';"
        );

        // Remove the X-Powered-By: PHP header (hides tech stack from attackers)
        $response->headers->remove('X-Powered-By');
        header_remove('X-Powered-By');

        return $response;
    }
}
