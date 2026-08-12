<?php

namespace App\Http\Requests\Store;

use App\Enums\BankAccountTypeEnum;
use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rules\Enum;

class StoreStoreRequest extends FormRequest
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
     * @return array<string, ValidationRule|array|string>
     */
    public function rules(): array
    {
        return [
            'name' => 'required|string|max:255',
            'contact_email' => 'nullable|email|max:255',
            'country' => 'nullable|string|max:100',
            'contact_number' => 'required|numeric|digits_between:7,15',
            'address' => 'required|string|max:500',
            'landmark' => 'nullable|string|max:255',
            'city' => 'nullable|string|max:100',
            'state' => 'nullable|string|max:100',
            'zipcode' => 'nullable|string|max:20',
            'latitude' => 'nullable|numeric|between:-90,90',
            'longitude' => 'nullable|numeric|between:-180,180',
            'timing' => 'nullable',
            'store_logo' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:1024',
            'category_id'         => 'nullable|integer',
            'description'          => 'nullable|string|max:150',
            'short_description'          => 'nullable|string|max:150',
            'store_banner' => 'sometimes|image|mimes:jpeg,png,jpg,webp|max:1024',
            'address_proof' => 'nullable|file|mimes:pdf,jpg,jpeg,png,webp|max:2048',
            'voided_check' => 'nullable|file|mimes:pdf,jpg,jpeg,png,webp|max:2048',
            'tax_name' => 'nullable|string|max:255',
            'tax_number' => 'nullable|string|max:50',
            'bank_name' => 'nullable|string|max:255',
            'bank_branch_code' => 'nullable|string|max:50',
            'account_holder_name' => 'nullable|string|max:255',
            'account_number' => 'nullable|numeric',
            'routing_number' => 'nullable|numeric',
            'bank_account_type' => ['nullable', new Enum(BankAccountTypeEnum::class)],
            'shipping_method' => 'nullable|string|in:delivery,pickup',
            'delivery_radius' => 'required_if:shipping_method,delivery|nullable|numeric|min:0',
            'shipping_cost_type' => 'required_if:shipping_method,delivery|nullable|string|in:fixed,radius_based,free_over_amount',
            'fixed_delivery_charge' => 'required_if:shipping_cost_type,fixed|nullable|numeric|min:0',
            'per_km_charge' => 'required_if:shipping_cost_type,radius_based|nullable|numeric|min:0',
            'minimum_order_amount' => 'required_if:shipping_cost_type,free_over_amount|nullable|numeric|min:0',
            // 'delivery_radius'     => 'nullable|numeric|min:0',
            // 'shipping_cost_type'  => 'nullable|string|in:fixed,radius_based,free_over_amount',
            // 'fixed_delivery_charge' => 'nullable|numeric|min:0',
            // 'per_km_charge'       => 'nullable|numeric|min:0',
            // 'minimum_order_amount'=> 'nullable|numeric|min:0',
        ];
    }
}
