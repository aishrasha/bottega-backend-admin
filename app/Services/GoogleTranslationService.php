<?php

namespace App\Services;

use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class GoogleTranslationService
{
    /**
     * Keys in API responses that contain dynamic translatable text.
     */
    protected array $translatableKeys = [
        'message',
        'title',
        'name',
        'description',
        'short_description',
        'question',
        'answer',
        'comment',
        'review',
        'feedback',
        'about_us',
        'promotional_text',
        'return_replacement_policy',
        'refund_policy',
        'terms_and_conditions',
        'delivery_policy',
        'warranty_period',
        'guarantee_period',
        'made_in',
        'tax_name',
        'category_name',
        'brand_name',
        'store_name',
        'seller_name',
        'product_name',
        'address',
        'city',
        'state',
        'country',
        'landmark',
        'header',
        'sub_header',
        'seo_title',
        'seo_description',
        'seo_keywords',
        'attribute_name',
        'attribute_value',
        'value',
    ];

    /**
     * Keys in API responses that must NEVER be translated.
     */
    protected array $ignoredKeys = [
        'id',
        'uuid',
        'autoproduct_id',
        'autostore_id',
        'seller_id',
        'category_id',
        'brand_id',
        'user_id',
        'parent_id',
        'slug',
        'parent_slug',
        'type',
        'status',
        'store_status',
        'image',
        'banner',
        'icon',
        'active_icon',
        'logo',
        'store_logo',
        'store_banner',
        'main_image',
        'additional_images',
        'background_image',
        'profile_image',
        'address_proof',
        'voided_check',
        'video_link',
        'video_type',
        'url',
        'email',
        'contact_email',
        'mobile',
        'contact_number',
        'iso_2',
        'country_code',
        'currency_code',
        'background_type',
        'background_color',
        'font_color',
        'fulfillment_type',
        'shipping_method',
        'shipping_cost_type',
        'verification_status',
        'visibility_status',
        'created_at',
        'updated_at',
        'deleted_at',
        'email_verified_at',
        'remember_token',
        'password',
        'token',
        'latitude',
        'longitude',
        'zipcode',
        'tax_number',
        'iban_number',
        'stripe_number',
        'bank_name',
        'bank_branch_code',
        'account_holder_name',
        'account_number',
        'routing_number',
        'bank_account_type',
        'ratings',
        'rating_count',
        'price',
        'commission',
        'minimum_order_quantity',
        'quantity_step_size',
        'total_allowed_quantity',
    ];

    /**
     * Translate a single string to the target language.
     *
     * @param string $text
     * @param string $targetLang
     * @param string $sourceLang
     * @return string
     */
    public function translate(string $text, string $targetLang, string $sourceLang = 'auto'): string
    {
        $text = trim($text);
        if ($this->shouldSkipTranslation($text, $targetLang)) {
            return $text;
        }

        $targetLang = strtolower($targetLang);
        $cacheKey = 'gt_tr_' . md5($targetLang . '_' . $text);

        return Cache::rememberForever($cacheKey, function () use ($text, $targetLang, $sourceLang) {
            return $this->fetchTranslationFromGoogle($text, $targetLang, $sourceLang);
        });
    }

    /**
     * Recursively translate dynamic fields within a data array or object.
     *
     * @param mixed $data
     * @param string $targetLang
     * @return mixed
     */
    public function translateData(mixed $data, string $targetLang): mixed
    {
        if (empty($targetLang)) {
            return $data;
        }

        if (is_array($data)) {
            $translatedData = [];
            foreach ($data as $key => $value) {
                if (in_array((string)$key, $this->ignoredKeys, true)) {
                    $translatedData[$key] = $value;
                    continue;
                }

                $keyStr = (string)$key;
                if (is_string($value) && (
                    in_array($keyStr, $this->translatableKeys, true) ||
                    str_ends_with($keyStr, '_name') ||
                    str_ends_with($keyStr, '_title') ||
                    str_ends_with($keyStr, '_description')
                )) {
                    $translatedData[$key] = $this->translate($value, $targetLang);
                } elseif (is_array($value)) {
                    // For arrays like 'tags' or 'custom_fields'
                    if (in_array((string)$key, ['tags', 'custom_fields'], true)) {
                        $translatedData[$key] = $this->translateNestedCustomFields($value, $targetLang);
                    } else {
                        $translatedData[$key] = $this->translateData($value, $targetLang);
                    }
                } else {
                    $translatedData[$key] = $value;
                }
            }
            return $translatedData;
        }

        return $data;
    }

    /**
     * Helper to translate custom_fields or tags array.
     */
    protected function translateNestedCustomFields(mixed $data, string $targetLang): mixed
    {
        if (is_string($data)) {
            return $this->translate($data, $targetLang);
        }

        if (is_array($data)) {
            $res = [];
            foreach ($data as $k => $v) {
                if (is_string($v)) {
                    $res[$k] = $this->translate($v, $targetLang);
                } elseif (is_array($v)) {
                    $res[$k] = $this->translateData($v, $targetLang);
                } else {
                    $res[$k] = $v;
                }
            }
            return $res;
        }

        return $data;
    }

    /**
     * Determine if string translation should be skipped.
     */
    protected function shouldSkipTranslation(string $text, string $targetLang): bool
    {
        if ($text === '' || strlen($text) <= 1) {
            return true;
        }

        // Skip numeric strings, booleans, dates, URLs, emails
        if (is_numeric($text) || preg_match('/^(true|false|https?:\/\/|[\w\.-]+@[\w\.-]+)/i', $text)) {
            return true;
        }

        // Skip if text consists only of numbers and symbols
        if (preg_match('/^[0-9\W]+$/u', $text)) {
            return true;
        }

        return false;
    }

    /**
     * Perform HTTP request to Google Translate API endpoints.
     */
    protected function fetchTranslationFromGoogle(string $text, string $targetLang, string $sourceLang): string
    {
        $apiKey = config('services.google.translate_key') ?? env('GOOGLE_TRANSLATE_API_KEY');

        // 1. If official Google Cloud Translate API Key is set
        if (!empty($apiKey)) {
            try {
                $response = Http::timeout(5)->post('https://translation.googleapis.com/language/translate/v2', [
                    'q' => $text,
                    'target' => $targetLang,
                    'source' => $sourceLang === 'auto' ? null : $sourceLang,
                    'key' => $apiKey,
                    'format' => 'text',
                ]);

                if ($response->successful()) {
                    $resData = $response->json();
                    $translatedText = $resData['data']['translations'][0]['translatedText'] ?? null;
                    if (!empty($translatedText)) {
                        return html_entity_decode($translatedText, ENT_QUOTES, 'UTF-8');
                    }
                }
            } catch (\Throwable $e) {
                Log::warning('Google Cloud Translate API error: ' . $e->getMessage());
            }
        }

        // 2. Free Google Translate API endpoints fallback
        $clients = ['dict-chrome-ex', 'gtx'];
        $userAgent = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36';

        foreach ($clients as $client) {
            try {
                $url = sprintf(
                    'https://translate.googleapis.com/translate_a/single?client=%s&sl=%s&tl=%s&dt=t&q=%s',
                    $client,
                    $sourceLang,
                    $targetLang,
                    rawurlencode($text)
                );

                $response = Http::withHeaders([
                    'User-Agent' => $userAgent,
                    'Accept' => '*/*',
                ])->timeout(5)->get($url);

                if ($response->successful()) {
                    $json = $response->json();
                    if (isset($json[0]) && is_array($json[0])) {
                        $translatedParts = [];
                        foreach ($json[0] as $segment) {
                            if (isset($segment[0]) && is_string($segment[0])) {
                                $translatedParts[] = $segment[0];
                            }
                        }
                        if (!empty($translatedParts)) {
                            return implode('', $translatedParts);
                        }
                    }
                }
            } catch (\Throwable $e) {
                Log::warning("Google Translate free endpoint ({$client}) failed: " . $e->getMessage());
            }
        }

        // Fallback to original text if all translation requests fail
        return $text;
    }
}
