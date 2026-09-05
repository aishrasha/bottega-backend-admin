<?php

namespace App\Http\Requests\User\Wallet;

use App\Enums\Payment\PaymentTypeEnum;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class PrepareWalletRechargeRequest extends FormRequest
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
        $rules = [
            'amount' => ['required', 'numeric', 'min:1'],
            'payment_method' => ['required', Rule::in(  PaymentTypeEnum::RAZORPAY(), PaymentTypeEnum::STRIPE(), PaymentTypeEnum::PAYSTACK(), PaymentTypeEnum::FLUTTERWAVE())],
            'description' => ['nullable', 'string', 'max:255'],
            'redirect_url' => ['nullable'],
        ];
        if (!empty($this->input('redirect_url'))) {
            $rules['redirect_url'] = ['required', 'url'];
        }
        return $rules;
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
            'amount' => __('validation.attributes.amount'),
            'payment_method' => __('validation.attributes.payment_method'),
        ];
    }
}
