<?php

namespace App\Http\Middleware;

use App\Models\User;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\Auth;
use Laravel\Sanctum\PersonalAccessToken;
use Symfony\Component\HttpFoundation\Response;

class SellerQueryTokenAuthenticate
{
    /**
     * Supported locales in the application.
     */
    protected array $supportedLocales = ['it', 'en', 'de', 'es', 'fr', 'zh'];

    /**
     * Handle an incoming request.
     *
     * If a ?token= is present in the query, attempt to authenticate the request using the provided personal access token.
     * On success, set the user's preferred language, update session locale, and redirect to the path without the query token.
     */
    public function handle(Request $request, Closure $next): Response
    {
        $rawToken = $request->query('token');

        if (!empty($rawToken)) {
            $accessToken = PersonalAccessToken::findToken($rawToken);
            if ($accessToken && $accessToken->tokenable instanceof User) {
                $user = $accessToken->tokenable;
                Auth::login($user);

                if (!empty($user->language)) {
                    $userLang = strtolower(trim($user->language));
                    if (in_array($userLang, $this->supportedLocales, true)) {
                        session(['locale' => $userLang]);
                        App::setLocale($userLang);
                    }
                }

                // Redirect to the same URL without the token parameter to keep URL clean and secure
                $url = $request->url();
                $queryParams = $request->except('token');
                if (!empty($queryParams)) {
                    $url .= '?' . http_build_query($queryParams);
                }
                return redirect()->to($url);
            }

            // Invalid/expired token, redirect unauthenticated users to seller login
            if (!Auth::check()) {
                return redirect()->route('seller.login')->with('error', __('labels.invalid_or_expired_token') ?? 'Invalid or expired token.');
            }
        }

        return $next($request);
    }
}
