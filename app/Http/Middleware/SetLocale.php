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

        // 1. Check HTTP request headers or query/body param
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

        // 2. Check authenticated user's saved language preference if header wasn't set
        if (!$locale) {
            $user = $request->user() ?? auth('sanctum')->user();
            if ($user && !empty($user->language)) {
                $userLocale = strtolower(trim($user->language));
                if (in_array($userLocale, $this->supportedLocales, true)) {
                    $locale = $userLocale;
                }
            }
        }

        // 3. Check web session if present
        if (!$locale && session()->has('locale')) {
            $sessionLocale = strtolower(trim(session()->get('locale')));
            if (in_array($sessionLocale, $this->supportedLocales, true)) {
                $locale = $sessionLocale;
            }
        }

        // 4. Default to application locale ('it')
        if (!$locale) {
            $locale = config('app.locale', 'it');
        }

        App::setLocale($locale);

        return $next($request);
    }
}
