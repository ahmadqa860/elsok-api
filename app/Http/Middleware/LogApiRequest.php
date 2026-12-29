<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class LogApiRequest
{
    public function handle(Request $request, Closure $next)
    {
        if ($request->is('api/*') && $request->method() !== 'OPTIONS') {
            Log::channel('single')->info('API_REQUEST', [
                'method' => $request->method(),
                'url' => $request->fullUrl(),
                'input' => $request->except(['password', 'password_confirmation', 'token']),
                'files' => array_keys($request->allFiles()),
                'headers' => [
                    'authorization' => $request->bearerToken() ? 'Bearer ***' : null,
                    'content_type' => $request->header('Content-Type'),
                ],
            ]);
        }
        return $next($request);
    }
}
