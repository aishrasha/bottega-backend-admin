<?php

namespace App\Http\Middleware;

use App\Services\GoogleTranslationService;
use Closure;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\App;
use Symfony\Component\HttpFoundation\Response;

class TranslateDynamicApiDataMiddleware
{
    protected GoogleTranslationService $translationService;

    /**
     * Supported locales in the application.
     */
    protected array $supportedLocales = ['it', 'en', 'de', 'es', 'fr', 'zh'];

    public function __construct(GoogleTranslationService $translationService)
    {
        $this->translationService = $translationService;
    }

    /**
     * Handle an incoming request and translate JSON response data if target locale is not Italian.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        // Determine target locale
        $targetLang = null;

        // 1. Check authenticated user's saved language preference from users table
        $user = $this->resolveUser($request);
        if ($user && !empty($user->language)) {
            $userLang = strtolower(trim($user->language));
            if (in_array($userLang, $this->supportedLocales, true)) {
                $targetLang = $userLang;
            }
        }

        // 2. Check HTTP request headers or query/body param if user language wasn't set
        if (!$targetLang) {
            $headerLang = $request->header('lang') 
                ?? $request->header('X-App-Locale') 
                ?? $request->header('Accept-Language') 
                ?? $request->input('lang') 
                ?? $request->input('locale');
            if ($headerLang) {
                $parsedLang = strtolower(substr(trim($headerLang), 0, 2));
                if (in_array($parsedLang, $this->supportedLocales, true)) {
                    $targetLang = $parsedLang;
                }
            }
        }

        // 3. Fallback to current application locale
        if (!$targetLang) {
            $targetLang = strtolower(App::getLocale());
        }

        if (empty($targetLang)) {
            $targetLang = 'it';
        }

        // Translate JsonResponse payloads
        if ($response instanceof JsonResponse) {
            $data = $response->getData(true);
            if (is_array($data)) {
                $translatedData = $this->translationService->translateData($data, $targetLang);
                $response->setData($translatedData);
            }
        }

        return $response;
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
