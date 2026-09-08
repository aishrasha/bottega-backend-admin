<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\App;

class SetLocale
{
    /**
     * Supported locales in the application.
     */
    protected array $supportedLocales = ['it', 'en', 'de', 'es', 'fr', 'zh'];

    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle(Request $request, Closure $next)
    {
        $locale = null;

        // 1. Check if token is provided in request (query or bearer token)
        $rawToken = $request->query('token') ?? $request->bearerToken();
        if (!empty($rawToken)) {
            try {
                $accessToken = \Laravel\Sanctum\PersonalAccessToken::findToken($rawToken);
                if ($accessToken && $accessToken->tokenable && !empty($accessToken->tokenable->language)) {
                    $tokenLocale = strtolower(trim($accessToken->tokenable->language));
                    if (in_array($tokenLocale, $this->supportedLocales, true)) {
                        $locale = $tokenLocale;
                        session(['locale' => $locale]);
                    }
                }
            } catch (\Throwable $e) {
                // Ignore error
            }
        }

        // 2. Check web session if present (explicit web user selection)
        if (!$locale && session()->has('locale')) {
            $sessionLocale = strtolower(trim(session()->get('locale')));
            if (in_array($sessionLocale, $this->supportedLocales, true)) {
                $locale = $sessionLocale;
            }
        }

        // 2. Check authenticated user's saved language preference from users table
        $user = $this->resolveUser($request);
        if (!$locale && $user && !empty($user->language)) {
            $userLocale = strtolower(trim($user->language));
            if (in_array($userLocale, $this->supportedLocales, true)) {
                $locale = $userLocale;
            }
        }

        // 3. Check HTTP request headers or query/body param if locale not yet set
        if (!$locale) {
            $headerLang = $request->header('lang') 
                ?? $request->header('X-App-Locale') 
                ?? $request->header('Accept-Language') 
                ?? $request->input('lang') 
                ?? $request->input('locale');

            if ($headerLang) {
                $parsedLocale = strtolower(substr(trim($headerLang), 0, 2));
                if (in_array($parsedLocale, $this->supportedLocales, true)) {
                    $locale = $parsedLocale;
                }
            }
        }

        // 4. Default to application locale ('it')
        if (!$locale) {
            $locale = config('app.locale', 'it');
        }

        // Synchronize authenticated user's language setting in DB if different
        if ($user && $user->language !== $locale) {
            try {
                $user->update(['language' => $locale]);
            } catch (\Throwable $e) {
                // Ignore failure if read-only or during boot
            }
        }

        App::setLocale($locale);

        return $next($request);
    }

    /**
     * Resolve authenticated user from Sanctum token or request.
     */
    protected function resolveUser(Request $request)
    {
        $user = $request->user();
        if ($user) {
            return $user;
        }

        try {
            if ($token = $request->bearerToken()) {
                $accessToken = \Laravel\Sanctum\PersonalAccessToken::findToken($token);
                if ($accessToken && $accessToken->tokenable) {
                    return $accessToken->tokenable;
                }
            }
        } catch (\Throwable $e) {
            // Ignore error
        }

        try {
            return auth('sanctum')->user();
        } catch (\Throwable $e) {
            return null;
        }
    }
}
