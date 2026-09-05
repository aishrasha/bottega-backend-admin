<?php

namespace App\Http\Requests\ProductFaq;

use App\Enums\ActiveInactiveStatusEnum;
use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rules\Enum;

class StoreUpdateProductFaqRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true; // Authorization is handled in the controller
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, ValidationRule|array|string>
     */
    public function rules(): array
    {
        return [
            'product_id' => 'required|exists:products,id',
            'question' => 'required|string|max:1000',
            'answer' => 'required|string|max:5000',
            'status' => ['nullable', new Enum(ActiveInactiveStatusEnum::class)],
        ];
    }

    /**
     * Prepare the data for validation.
     */
    protected function prepareForValidation(): void
    {
        // Set default values
        $this->merge([
            'status' => $this->status ?? 'active',
        ]);
    }

    /**
     * Get custom messages for validator errors.
     */
    public function messages(): array
    {
        return [];
    }

    public function attributes(): array
    {
        return [
            'product_id' => __('validation.attributes.product_id'),
            'question' => __('validation.attributes.question'),
            'answer' => __('validation.attributes.answer'),
            'status' => __('validation.attributes.status'),
        ];
    }
}
