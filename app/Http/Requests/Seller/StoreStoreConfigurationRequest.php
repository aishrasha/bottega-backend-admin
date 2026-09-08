<?php

namespace App\Http\Requests\Seller;

use Illuminate\Foundation\Http\FormRequest;

class StoreStoreConfigurationRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'store_timing' => 'nullable|string',
            'status' => 'required|string|in:online,offline',
            'max_delivery_distance' => 'nullable|numeric',
            'domestic_shipping_charges' => 'nullable|numeric',
            'international_shipping_charges' => 'nullable|numeric',
            'description' => 'nullable|string',
            'about_us' => 'nullable|string',
            'promotional_text' => 'nullable|string',
            'return_replacement_policy' => 'nullable|string',
            'refund_policy' => 'required|string',
            'terms_and_conditions' => 'required|string',
            'delivery_policy' => 'required|string',
            'metadata' => 'nullable|array'
        ];
    }

    /**
     * Get custom messages for validator errors.
     *
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [];
    }

    public function attributes(): array
    {
        return [
            'store_timing' => __('validation.attributes.store_timing'),
            'status' => __('validation.attributes.status'),
            'max_delivery_distance' => __('validation.attributes.max_delivery_distance'),
            'domestic_shipping_charges' => __('validation.attributes.domestic_shipping_charges'),
            'international_shipping_charges' => __('validation.attributes.international_shipping_charges'),
            'return_replacement_policy' => __('validation.attributes.return_replacement_policy'),
            'refund_policy' => __('validation.attributes.refund_policy'),
            'terms_and_conditions' => __('validation.attributes.terms_and_conditions'),
            'delivery_policy' => __('validation.attributes.delivery_policy'),
        ];
    }

}
