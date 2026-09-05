<?php

namespace App\Http\Requests\Seller;

use App\Enums\Seller\SellerVerificationStatusEnum;
use App\Enums\Seller\SellerVisibilityStatusEnum;
use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Support\Facades\Route;
use Illuminate\Validation\Rules\Enum;

class StoreSellerRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true; // Authorization is handled in the controller
    }

    /**
     * Prepare the data for validation (Runs BEFORE validation rules execute).
     */
    protected function prepareForValidation(): void
    {
        if ($this->has('vat_number') && !$this->has('tax_number')) {
            $this->merge([
                'tax_number' => $this->vat_number,
            ]);
        }
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, ValidationRule|array|string>
     */
    public function rules(): array
    {
        $isAutosave = $this->boolean('autosave') || $this->input('autosave') == 1;

        if ($isAutosave) {
            return [
                'autosave' => 'nullable',
                'autostore_id' => 'nullable|integer',
                'first_name' => 'nullable|string|max:255',
                'last_name' => 'nullable|string|max:255',
                'email' => 'nullable|string|email|max:255',
                'mobile' => 'nullable|string',
                'password' => 'nullable|string',
                'name' => 'nullable|string|max:255',
                'address' => 'nullable|string|max:255',
                'city' => 'nullable|string|max:255',
                'state' => 'nullable|string|max:255',
                'zipcode' => 'nullable|string|max:255',
                'country' => 'nullable|string|max:255',
                'tax_number' => 'nullable|string|max:50',
                'iban_number' => 'nullable|string|max:50',
                'stripe_number' => 'nullable|string|max:50',
                'national_identity_card' => 'nullable|file|mimes:jpeg,png,jpg,webp,pdf|max:2048',
                'authorized_signature' => 'nullable|file|mimes:jpeg,png,jpg,webp,pdf|max:2048',
            ];
        }

        $rules = [
            // User fields
            'first_name' => 'required_without:user_id|string|max:255',
            'last_name' => 'required_without:user_id|string|max:255',
            'email' => 'required_without:user_id|string|email|max:255|unique:users,email',
            'mobile' => 'required_without:user_id|regex:/^([0-9\s\-\+\(\)]*)$/|min:7|unique:users,mobile',
            'password' => 'required_without:user_id|string',

            // Store fields
            'name' => 'required|string|max:255', // Store name stored in stores table

            // Seller fields
            //'user_id' => 'nullable|exists:users,id',
            'address' => 'required|string|max:255',
            'city' => 'nullable|string|max:255',
            'state' => 'nullable|string|max:255',
            'landmark' => 'nullable|string|max:255',
            'zipcode' => 'nullable|string|max:255',
            'country' => 'nullable|string|max:255|exists:countries,name',

            'tax_number' => 'required|string|max:50',
            'iban_number' => 'required|string|max:50',
            'stripe_number' => 'required|string|max:50',

            'latitude' => 'nullable|string|max:255',
            'longitude' => 'nullable|string|max:255',
            'business_license' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048',
            'articles_of_incorporation' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048',
            'national_identity_card' => 'required|image|mimes:jpeg,png,jpg,webp|max:2048',
            'authorized_signature' => 'required|image|mimes:jpeg,png,jpg,webp|max:2048',
            'verification_status' => ['nullable', new Enum(SellerVerificationStatusEnum::class)],
            'visibility_status' => ['nullable', new Enum(SellerVisibilityStatusEnum::class)],
        ];
        if (!Route::is('seller-api.register')) {
            $rules['verification_status'] = ['required', new Enum(SellerVerificationStatusEnum::class)];
            $rules['visibility_status'] = ['required', new Enum(SellerVisibilityStatusEnum::class)];
        }
        return $rules;
    }
    public function messages(): array
    {
        return [
            'first_name.required_without' => __('validation.required', ['attribute' => __('validation.attributes.first_name')]),
            'last_name.required_without' => __('validation.required', ['attribute' => __('validation.attributes.last_name')]),
            'name.required' => __('validation.required', ['attribute' => __('validation.attributes.name')]),
            'email.required_without' => __('validation.required', ['attribute' => __('validation.attributes.email')]),
            'mobile.required_without' => __('validation.required', ['attribute' => __('validation.attributes.mobile')]),
            'password.required_without' => __('validation.required', ['attribute' => __('validation.attributes.password')]),
            'national_identity_card.required' => __('validation.required', ['attribute' => __('validation.attributes.national_identity_card')]),
            'authorized_signature.required' => __('validation.required', ['attribute' => __('validation.attributes.authorized_signature')]),
            'tax_number.required' => __('validation.required', ['attribute' => __('validation.attributes.tax_number')]),
            'country.exists' => __('validation.exists', ['attribute' => __('validation.attributes.country')]),
        ];
    }

    public function attributes(): array
    {
        return [
            'first_name' => __('validation.attributes.first_name'),
            'last_name' => __('validation.attributes.last_name'),
            'email' => __('validation.attributes.email'),
            'mobile' => __('validation.attributes.mobile'),
            'password' => __('validation.attributes.password'),
            'name' => __('validation.attributes.name'),
            'tax_number' => __('validation.attributes.tax_number'),
            'vat_number' => __('validation.attributes.vat_number'),
            'iban_number' => __('validation.attributes.iban_number'),
            'stripe_number' => __('validation.attributes.stripe_number'),
            'national_identity_card' => __('validation.attributes.national_identity_card'),
            'authorized_signature' => __('validation.attributes.authorized_signature'),
            'country' => __('validation.attributes.country'),
        ];
    }
}
