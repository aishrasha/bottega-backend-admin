<?php

namespace App\Http\Requests\Store;

use App\Enums\BankAccountTypeEnum;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rules\Enum;

class UpdateStoreRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Prepare the data for validation.
     */
    protected function prepareForValidation(): void
    {
        // Nullify delivery-specific fields if pickup is selected
        if ($this->input('shipping_method') === 'pickup') {
            $this->merge([
                'delivery_radius' => null,
                'shipping_cost_type' => null,
                'fixed_delivery_charge' => null,
                'per_km_charge' => null,
                'minimum_order_amount' => null,
            ]);
        }

        // 1. Process timing array (opening hours)
        if ($this->has('timing')) {
            $timing = $this->input('timing');
            if (is_array($timing)) {
                $allDays = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
                
                $passedDaysMap = [];
                foreach ($timing as $key => $item) {
                    if (!is_array($item)) continue;
                    $dayName = strtolower($item['day'] ?? (is_string($key) ? $key : ''));
                    if ($dayName) {
                        $passedDaysMap[$dayName] = $item;
                    }
                }

                $formattedTiming = [];
                foreach ($allDays as $dayKey) {
                    if (isset($passedDaysMap[$dayKey])) {
                        $item = $passedDaysMap[$dayKey];
                        $isClosed = !empty($item['closed']) || (isset($item['status']) && $item['status'] === 'closed');
                        if ($isClosed) {
                            $formattedTiming[] = [
                                'day' => $dayKey,
                                'closed' => true,
                            ];
                        } else {
                            $formattedTiming[] = [
                                'day' => $dayKey,
                                'open' => $item['open'] ?? ($item['open_time'] ?? '08:00'),
                                'close' => $item['close'] ?? ($item['close_time'] ?? '19:00'),
                            ];
                        }
                    } else {
                        // Any day not passed in request is automatically marked as closed
                        $formattedTiming[] = [
                            'day' => $dayKey,
                            'closed' => true,
                        ];
                    }
                }

                $this->merge(['timing' => $formattedTiming]);
            }
        }

        // 2. Process available_days
        if ($this->has('available_days')) {
            $availableDays = $this->input('available_days');
            if (is_array($availableDays)) {
                $this->merge([
                    'available_days' => array_values(array_map('strtolower', $availableDays))
                ]);
            }
        }

        // 3. Process time_slots
        if ($this->has('time_slots')) {
            $timeSlots = $this->input('time_slots');
            if (is_array($timeSlots)) {
                $formattedSlots = [];
                foreach ($timeSlots as $slot) {
                    if (is_array($slot) && isset($slot['start'], $slot['end'])) {
                        $formattedSlots[] = [
                            'start' => (string)$slot['start'],
                            'end'   => (string)$slot['end'],
                        ];
                    } elseif (is_string($slot) && str_contains($slot, '-')) {
                        [$start, $end] = explode('-', $slot, 2);
                        $formattedSlots[] = [
                            'start' => trim($start),
                            'end'   => trim($end),
                        ];
                    }
                }
                $this->merge(['time_slots' => $formattedSlots]);
            }
        }
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'name' => 'sometimes|required|string|max:255',
            'contact_email' => 'nullable|email|max:255',
            'contact_number' => 'sometimes|required|numeric|digits_between:7,15',
            'category_id'          => 'nullable|integer',
            'short_description'    => 'nullable|string|max:150',
            'address' => 'sometimes|required|string|max:500',
            'landmark' => 'nullable|string|max:255',
            'city' => 'nullable|string|max:100',
            'state' => 'nullable|string|max:100',
            'zipcode' => 'nullable|string|max:20',
            'latitude' => 'nullable|numeric|between:-90,90',
            'longitude' => 'nullable|numeric|between:-180,180',
            'timing' => 'nullable|array',
            'available_days' => 'nullable|array',
            'time_slots' => 'nullable|array',
            'store_logo' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:1024',
            'store_banner' => 'sometimes|image|mimes:jpeg,png,jpg,webp|max:1024',
            'country' => 'nullable|string|max:100',
            'tax_number' => 'nullable|string|max:50',
            'iban_number' => 'nullable|string|max:50',
            'stripe_number' => 'nullable|string|max:255',
            'bank_name' => 'nullable|string|max:255',
            'bank_branch_code' => 'nullable|string|max:50',
            'account_holder_name' => 'nullable|string|max:255',
            'account_number' => 'nullable|numeric',
            'routing_number' => 'nullable|numeric',
            'bank_account_type' => ['nullable', new Enum(BankAccountTypeEnum::class)],
            'shipping_method' => 'nullable|string|in:delivery,pickup,both',
            'delivery_radius' => 'required_if:shipping_method,delivery,both|nullable|numeric|min:0',
            'order_preparation_time' => 'nullable|integer|min:0',
            'shipping_cost_type' => 'required_if:shipping_method,delivery,both|nullable|string|in:fixed,radius_based,free_over_amount,free',
            'fixed_delivery_charge' => 'required_if:shipping_cost_type,fixed|nullable|numeric|min:0',
            'per_km_charge' => 'required_if:shipping_cost_type,radius_based|nullable|numeric|min:0',
            'minimum_order_amount' => 'required_if:shipping_cost_type,free_over_amount|nullable|numeric|min:0',
        ];
    }
}
