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

        // 1. Process timing array (Opening/Closing Hours: simple day, status, open, close - NO slots)
        if ($this->has('timing')) {
            $timing = $this->input('timing');

            if (is_string($timing)) {
                $decoded = json_decode($timing, true);
                if (is_array($decoded)) {
                    $timing = $decoded;
                }
            }

            if (is_array($timing)) {
                $allDays = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
                $passedDaysMap = [];

                foreach ($timing as $key => $item) {
                    if (!is_array($item)) continue;
                    $dayName = strtolower(trim($item['day'] ?? (is_string($key) ? $key : '')));
                    if ($dayName) {
                        $passedDaysMap[$dayName] = $item;
                    }
                }

                $formattedTiming = [];
                foreach ($allDays as $dayKey) {
                    if (isset($passedDaysMap[$dayKey])) {
                        $item = $passedDaysMap[$dayKey];
                        $rawStatus = $item['status'] ?? null;
                        $isClosed = !empty($item['closed']) || $rawStatus === false || $rawStatus === 'false' || $rawStatus === 'closed' || $rawStatus === 0 || $rawStatus === '0';
                        $statusBool = !$isClosed;

                        if ($statusBool) {
                            $openVal = isset($item['open']) ? trim((string)$item['open']) : (isset($item['open_time']) ? trim((string)$item['open_time']) : '');
                            $closeVal = isset($item['close']) ? trim((string)$item['close']) : (isset($item['close_time']) ? trim((string)$item['close_time']) : '');
                        } else {
                            $openVal = '';
                            $closeVal = '';
                        }

                        $formattedTiming[] = [
                            'day'    => $dayKey,
                            'status' => $statusBool,
                            'open'   => $openVal,
                            'close'  => $closeVal,
                        ];
                    } else {
                        $formattedTiming[] = [
                            'day'    => $dayKey,
                            'status' => false,
                            'open'   => '',
                            'close'  => '',
                        ];
                    }
                }

                $this->merge(['timing' => $formattedTiming]);
            }
        }

        // 2. Process available_days array (Delivery/Pickup Schedule with slots)
        if ($this->has('available_days')) {
            $availableDays = $this->input('available_days');
            \Log::info('UpdateStoreRequest: incoming available_days', ['raw' => $availableDays]);

            if (is_string($availableDays)) {
                $decoded = json_decode($availableDays, true);
                if (is_array($decoded)) {
                    $availableDays = $decoded;
                }
            }

            if (is_array($availableDays)) {
                $allDays = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
                $passedDaysMap = [];

                foreach ($availableDays as $key => $item) {
                    if (!is_array($item)) {
                        if (is_string($item) && in_array(strtolower(trim($item)), $allDays)) {
                            $passedDaysMap[strtolower(trim($item))] = ['day' => strtolower(trim($item)), 'status' => true];
                        }
                        continue;
                    }

                    $dayName = strtolower(trim($item['day'] ?? (is_string($key) ? $key : '')));
                    if ($dayName) {
                        $passedDaysMap[$dayName] = $item;
                    }
                }

                $formattedAvailableDays = [];
                foreach ($allDays as $dayKey) {
                    if (isset($passedDaysMap[$dayKey])) {
                        $item = $passedDaysMap[$dayKey];
                        $rawStatus = $item['status'] ?? null;
                        $isClosed = !empty($item['closed']) || $rawStatus === false || $rawStatus === 'false' || $rawStatus === 'closed' || $rawStatus === 0 || $rawStatus === '0';
                        $statusBool = !$isClosed;

                        $hasExplicitSlots = array_key_exists('slots', $item) && is_array($item['slots']);
                        $openVal = '';
                        $closeVal = '';
                        $slotsVal = [];

                        if ($statusBool) {
                            $openVal = isset($item['open']) ? trim((string)$item['open']) : (isset($item['open_time']) ? trim((string)$item['open_time']) : '');
                            $closeVal = isset($item['close']) ? trim((string)$item['close']) : (isset($item['close_time']) ? trim((string)$item['close_time']) : '');

                            // 1. Include primary slot if open and close values are present
                            if ($openVal !== '' && $closeVal !== '') {
                                $slotsVal[] = [
                                    'open'  => $openVal,
                                    'close' => $closeVal,
                                ];
                            }

                            // 2. Append explicit extra slots if present
                            if ($hasExplicitSlots) {
                                foreach ($item['slots'] as $s) {
                                    if (is_array($s)) {
                                        $sOpen = isset($s['open']) ? trim((string)$s['open']) : (isset($s['start']) ? trim((string)$s['start']) : '');
                                        $sClose = isset($s['close']) ? trim((string)$s['close']) : (isset($s['end']) ? trim((string)$s['end']) : '');
                                        if ($sOpen !== '' && $sClose !== '') {
                                            // Deduplicate if primary slot matches the first slot in explicit slots
                                            if (count($slotsVal) === 1 && $slotsVal[0]['open'] === $sOpen && $slotsVal[0]['close'] === $sClose) {
                                                continue;
                                            }
                                            $slotsVal[] = [
                                                'open'  => $sOpen,
                                                'close' => $sClose,
                                            ];
                                        }
                                    }
                                }
                            }
                        }

                        $formattedItem = [
                            'day'    => $dayKey,
                            'status' => $statusBool,
                            'slots'  => $slotsVal,
                        ];

                        $formattedAvailableDays[] = $formattedItem;
                    } else {
                        $formattedAvailableDays[] = [
                            'day'    => $dayKey,
                            'status' => false,
                            'slots'  => [],
                        ];
                    }
                }

                \Log::info('UpdateStoreRequest: formatted available_days', ['formatted' => $formattedAvailableDays]);
                $this->merge(['available_days' => $formattedAvailableDays]);
            }
        }

        // Unset time_slots so updates strictly modify available_days and do not write to time_slots
        $this->offsetUnset('time_slots');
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
            'city' => [
                'nullable',
                'string',
                'min:2',
                'max:100',
                function ($attribute, $value, $fail) {
                    if ($value && in_array(strtolower(trim((string)$value)), ['test', 'testing', 'demo', 'asdf', 'qwerty', 'xyz'])) {
                        $fail('please add correct city');
                    }
                }
            ],
            'state' => [
                'nullable',
                'string',
                'min:2',
                'max:100',
                function ($attribute, $value, $fail) {
                    if ($value && in_array(strtolower(trim((string)$value)), ['test', 'testing', 'demo', 'asdf', 'qwerty', 'xyz'])) {
                        $fail('please add correct state');
                    }
                }
            ],
            'zipcode' => [
                'nullable',
                'string',
                'max:20',
                function ($attribute, $value, $fail) {
                    if (!$value) return;
                    $country = strtolower(trim((string)($this->input('country') ?? $this->route('store')?->country ?? '')));
                    $val = trim((string)$value);
                    if ($country === 'india') {
                        if (!preg_match('/^[1-9][0-9]{5}$/', $val)) {
                            $fail('please add correct zipcode');
                        }
                    } else {
                        if (!preg_match('/^[0-9A-Za-z\s\-]{3,10}$/', $val)) {
                            $fail('please add correct zipcode');
                        }
                    }
                }
            ],
            'latitude' => 'nullable|numeric|between:-90,90',
            'longitude' => 'nullable|numeric|between:-180,180',
            'timing' => 'sometimes|nullable|array',
            'timing.*.day' => 'required_with:timing|string',
            'timing.*.status' => 'required_with:timing|boolean',
            'timing.*.open' => [
                'nullable',
                'string',
                function ($attribute, $value, $fail) {
                    preg_match('/timing\.(\d+)\.open/', $attribute, $matches);
                    $index = $matches[1] ?? null;
                    if ($index !== null) {
                        $timingArray = $this->input('timing');
                        $item = $timingArray[$index] ?? null;
                        if (is_array($item)) {
                            $statusBool = !empty($item['status']);
                            $val = trim((string)$value);
                            if ($statusBool && $val === '') {
                                $fail('Opening time is required when status is true.');
                            }
                            if (!$statusBool && $val !== '') {
                                $fail('Opening time must be empty when status is false.');
                            }
                        }
                    }
                }
            ],
            'timing.*.close' => [
                'nullable',
                'string',
                function ($attribute, $value, $fail) {
                    preg_match('/timing\.(\d+)\.close/', $attribute, $matches);
                    $index = $matches[1] ?? null;
                    if ($index !== null) {
                        $timingArray = $this->input('timing');
                        $item = $timingArray[$index] ?? null;
                        if (is_array($item)) {
                            $statusBool = !empty($item['status']);
                            $val = trim((string)$value);
                            if ($statusBool && $val === '') {
                                $fail('Closing time is required when status is true.');
                            }
                            if (!$statusBool && $val !== '') {
                                $fail('Closing time must be empty when status is false.');
                            }
                        }
                    }
                }
            ],
            'available_days' => 'nullable|array',
            'available_days.*.day' => 'nullable|string',
            'available_days.*.status' => 'nullable|boolean',
            'available_days.*.open' => 'nullable|string',
            'available_days.*.close' => 'nullable|string',
            'available_days.*.slots' => 'nullable|array',
            'available_days.*.slots.*.open' => 'nullable|string',
            'available_days.*.slots.*.close' => 'nullable|string',
            'store_logo' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:1024',
            'store_banner' => 'sometimes|image|mimes:jpeg,png,jpg,webp|max:1024',
            'country' => 'nullable|string|max:100|exists:countries,name',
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

    /**
     * Get custom messages for validator errors.
     *
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [
            'country.exists' => 'please add correct country',
            'state.min' => 'please add correct state',
            'city.min' => 'please add correct city',
            'zipcode.regex' => 'please add correct zipcode',
        ];
    }
}

