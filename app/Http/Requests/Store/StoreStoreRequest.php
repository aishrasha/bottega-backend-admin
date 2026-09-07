<?php

namespace App\Http\Requests\Store;

use App\Enums\BankAccountTypeEnum;
use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Support\Facades\Log;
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
     * Prepare the data for validation.
     */
    protected function prepareForValidation(): void
    {
        $isAutosave = $this->boolean('autosave') || $this->input('autosave') == 1;

        Log::info('StoreStoreRequest prepareForValidation: raw input', [
            'autosave' => $this->input('autosave'),
            'is_autosave_mode' => $isAutosave ? 1 : 0,
            'autostore_id' => $this->input('autostore_id'),
            'shipping_method' => $this->input('shipping_method'),
            'available_days' => $this->input('available_days'),
            'has_available_days' => $this->has('available_days'),
        ]);

        if ($this->has('shipping_method') && is_string($this->input('shipping_method'))) {
            $this->merge(['shipping_method' => strtolower(trim($this->input('shipping_method')))]);
        }

        // Nullify delivery-specific fields if pickup is selected
        if ($this->input('shipping_method') === 'pickup') {
            $this->merge([
                'delivery_radius' => null,
                'shipping_cost_type' => null,
                'fixed_delivery_charge' => null,
                'per_km_charge' => null,
                'minimum_order_amount' => null,
                'available_days' => null,
            ]);
        }

        // 1. Process timing array (opening hours)
        /*if ($this->has('timing')) {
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
                    $dayName = strtolower($item['day'] ?? (is_string($key) ? $key : ''));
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

                        $openVal = isset($item['open']) ? trim((string)$item['open']) : (isset($item['open_time']) ? trim((string)$item['open_time']) : '');
                        $closeVal = isset($item['close']) ? trim((string)$item['close']) : (isset($item['close_time']) ? trim((string)$item['close_time']) : '');

                        $formattedTiming[] = [
                            'day' => $dayKey,
                            'status' => $statusBool,
                            'open' => $openVal,
                            'close' => $closeVal,
                        ];
                    } else {
                        // Any day not passed in request is automatically marked as closed
                        $formattedTiming[] = [
                            'day' => $dayKey,
                            'status' => false,
                            'open' => '',
                            'close' => '',
                        ];
                    }
                }

                $this->merge(['timing' => $formattedTiming]);
            }
        }

        // 2. Process available_days
        if ($this->has('available_days')) {
            $availableDays = $this->input('available_days');
            if (is_string($availableDays)) {
                $decoded = json_decode($availableDays, true);
                if (is_array($decoded)) {
                    $availableDays = $decoded;
                }
            }
            if (is_array($availableDays)) {
                $this->merge([
                    'available_days' => array_values(array_map('strtolower', $availableDays))
                ]);
            }
        }

        // 3. Process time_slots
        if ($this->has('time_slots')) {
            $timeSlots = $this->input('time_slots');
            if (is_string($timeSlots)) {
                $decoded = json_decode($timeSlots, true);
                if (is_array($decoded)) {
                    $timeSlots = $decoded;
                }
            }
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
        }*/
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
                        $statusBool = $rawStatus === true || $rawStatus === 'true' || $rawStatus === 1 || $rawStatus === '1' || $rawStatus === 'active';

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
                        $statusBool = $rawStatus === true || $rawStatus === 'true' || $rawStatus === 1 || $rawStatus === '1' || $rawStatus === 'active';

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

                $this->merge(['available_days' => $formattedAvailableDays]);
            }
        }

        // Unset time_slots so store creation strictly uses available_days
        $this->offsetUnset('time_slots');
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
                'name' => 'nullable|string|max:255',
                'category_id' => 'nullable|integer|exists:categories,id',
                'contact_email' => 'nullable|email|max:255',
                'country' => 'nullable|string|max:100|exists:countries,name',
                'contact_number' => 'nullable|numeric|digits_between:7,15',
                'address' => 'nullable|string|max:500',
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
                        $country = strtolower(trim((string)$this->input('country')));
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
                'available_days' => 'nullable|array',
                'available_days.*.day' => 'nullable|string|in:monday,tuesday,wednesday,thursday,friday,saturday,sunday',
                'available_days.*.status' => 'nullable|boolean',
                'available_days.*.open' => 'nullable|string',
                'available_days.*.close' => 'nullable|string',
                'available_days.*.slots' => 'nullable|array',
                'available_days.*.slots.*.open' => 'nullable|string',
                'available_days.*.slots.*.close' => 'nullable|string',
                'timing' => 'nullable|array',
                'timing.*.day' => 'nullable|string|in:monday,tuesday,wednesday,thursday,friday,saturday,sunday',
                'timing.*.status' => 'nullable|boolean',
                'timing.*.open' => $this->timingOpenRule('timing'),
                'timing.*.close' => $this->timingCloseRule('timing'),
                'timing.*.slots' => 'nullable|array',
                'timing.*.slots.*.open' => 'nullable|string',
                'timing.*.slots.*.close' => 'nullable|string',
                'store_logo' => 'nullable|file|mimes:jpeg,png,jpg,webp|max:1024',
                'store_banner' => 'nullable|file|mimes:jpeg,png,jpg,webp|max:1024',
                'address_proof' => 'nullable|file|mimes:pdf,jpg,jpeg,png,webp|max:2048',
                'voided_check' => 'nullable|file|mimes:pdf,jpg,jpeg,png,webp|max:2048',
                'category_id' => 'nullable|integer',
                'description' => 'nullable|string|max:150',
                'short_description' => 'nullable|string|max:150',
                'tax_number' => 'nullable|string|max:50',
                'iban_number' => 'nullable|string|max:50',
                'stripe_number' => 'nullable|string|max:255',
                'shipping_method' => 'nullable|string|in:delivery,pickup,both',
                'delivery_radius' => 'nullable|numeric|min:0',
                'order_preparation_time' => 'nullable|integer|min:0',
                'shipping_cost_type' => 'nullable|string|in:fixed,radius_based,free_over_amount,free',
                'fixed_delivery_charge' => 'nullable|numeric|min:0',
                'per_km_charge' => 'nullable|numeric|min:0',
                'minimum_order_amount' => 'nullable|numeric|min:0',
            ];
        }

        return [
            'name' => 'required|string|max:255',
            'category_id' => 'nullable|integer',
            'contact_email' => 'nullable|email|max:255',
            'country' => 'required|string|max:100|exists:countries,name',
            'contact_number' => 'required|numeric|digits_between:7,15',
            'address' => 'required|string|max:500',
            'landmark' => 'required|string|max:255',
            'city' => [
                'required',
                'string',
                'min:2',
                'max:100',
                function ($attribute, $value, $fail) {
                    if (in_array(strtolower(trim((string)$value)), ['test', 'testing', 'demo', 'asdf', 'qwerty', 'xyz'])) {
                        $fail('please add correct city');
                    }
                }
            ],
            'state' => [
                'required',
                'string',
                'min:2',
                'max:100',
                function ($attribute, $value, $fail) {
                    if (in_array(strtolower(trim((string)$value)), ['test', 'testing', 'demo', 'asdf', 'qwerty', 'xyz'])) {
                        $fail('please add correct state');
                    }
                }
            ],
            'zipcode' => [
                'required',
                'string',
                'max:20',
                function ($attribute, $value, $fail) {
                    $country = strtolower(trim((string)$this->input('country')));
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
            'latitude' => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
            'timing' => 'required|array|min:1',
            'timing.*.day' => 'required|string',
            'timing.*.status' => 'required|boolean',
            'timing.*.open' => $this->timingOpenRule('timing'),
            'timing.*.close' =>  $this->timingCloseRule('timing'),
            // 'available_days' => 'required|array|min:1',
            // 'available_days.*' => 'required|string',
            'available_days' => 'required_if:shipping_method,delivery,both|nullable|array',
            'available_days.*.day' => 'required_with:available_days|string',
            'available_days.*.status' => 'required_with:available_days|boolean',
            'available_days.*.open' => 'nullable|string',
            'available_days.*.close' => 'nullable|string',
            'available_days.*.slots' => 'nullable|array',
            'available_days.*.slots.*.open' => 'nullable|string',
            'available_days.*.slots.*.close' => 'nullable|string',
            'timing.*.slots' => 'nullable|array',
            'timing.*.slots.*.open' => 'nullable|string',
            'timing.*.slots.*.close' => 'nullable|string',
            // 'time_slots' => 'required|array|min:1',
            'store_logo' => 'required|image|mimes:jpeg,png,jpg,webp|max:1024',
            'category_id'         => 'nullable|integer',
            'description'          => 'nullable|string|max:150',
            'short_description'          => 'nullable|string|max:150',
            'store_banner' => 'sometimes|image|mimes:jpeg,png,jpg,webp|max:1024',
            'address_proof' => 'nullable|file|mimes:pdf,jpg,jpeg,png,webp|max:2048',
            'voided_check' => 'nullable|file|mimes:pdf,jpg,jpeg,png,webp|max:2048',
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
            'order_preparation_time' => 'required_if:shipping_method,delivery,both|nullable|integer|min:0',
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
            'country.required' => 'please add correct country',
            'country.exists' => 'please add correct country',
            'state.required' => 'please add correct state',
            'state.min' => 'please add correct state',
            'city.required' => 'please add correct city',
            'city.min' => 'please add correct city',
            'zipcode.required' => 'please add correct zipcode',
            'zipcode.regex' => 'please add correct zipcode',
        ];
    }


    public function withValidator($validator): void
    {
        $validator->after(function ($validator) {
            if ($this->has('timing')) {
                $timing = $this->input('timing');
                if (is_array($timing)) {
                    foreach ($timing as $index => $item) {
                        if (!is_array($item)) continue;
                        $rawStatus = $item['status'] ?? null;
                        $statusBool = $rawStatus === true || $rawStatus === 'true' || $rawStatus === 1 || $rawStatus === '1' || $rawStatus === 'active';

                        if ($statusBool) {
                            $openVal = isset($item['open']) ? trim((string)$item['open']) : (isset($item['open_time']) ? trim((string)$item['open_time']) : '');
                            $closeVal = isset($item['close']) ? trim((string)$item['close']) : (isset($item['close_time']) ? trim((string)$item['close_time']) : '');

                            if ($openVal === '' || $closeVal === '') {
                                $dayName = ucfirst($item['day'] ?? ("Day " . ($index + 1)));
                                $validator->errors()->add(
                                    "timing.$index.open",
                                    "$dayName opening and closing times are required when timing status is true."
                                );
                            }
                        }
                    }
                }
            }

            if ($this->input('shipping_method') !== 'pickup' && $this->has('available_days')) {
                $days = $this->input('available_days');
                if (is_array($days)) {
                    foreach ($days as $index => $item) {
                        if (!is_array($item)) continue;
                        $rawStatus = $item['status'] ?? null;
                        $statusBool = $rawStatus === true || $rawStatus === 'true' || $rawStatus === 1 || $rawStatus === '1' || $rawStatus === 'active';

                        if ($statusBool) {
                            $openVal = isset($item['open']) ? trim((string)$item['open']) : (isset($item['open_time']) ? trim((string)$item['open_time']) : '');
                            $closeVal = isset($item['close']) ? trim((string)$item['close']) : (isset($item['close_time']) ? trim((string)$item['close_time']) : '');
                            $slots = isset($item['slots']) && is_array($item['slots']) ? $item['slots'] : [];

                            $hasValidSlot = false;
                            if ($openVal !== '' && $closeVal !== '') {
                                $hasValidSlot = true;
                            }
                            if (!$hasValidSlot && !empty($slots)) {
                                foreach ($slots as $s) {
                                    if (is_array($s)) {
                                        $sOpen = isset($s['open']) ? trim((string)$s['open']) : (isset($s['start']) ? trim((string)$s['start']) : '');
                                        $sClose = isset($s['close']) ? trim((string)$s['close']) : (isset($s['end']) ? trim((string)$s['end']) : '');
                                        if ($sOpen !== '' && $sClose !== '') {
                                            $hasValidSlot = true;
                                            break;
                                        }
                                    }
                                }
                            }

                            if (!$hasValidSlot) {
                                $dayName = ucfirst($item['day'] ?? ("Day " . ($index + 1)));
                                $validator->errors()->add(
                                    "available_days.$index.open",
                                    "$dayName is marked active for delivery/pickup schedule (available_days) but has no slot open and close times."
                                );
                            }
                        }
                    }
                }
            }

            $isAutosave = $this->boolean('autosave') || $this->input('autosave') == 1;

            if ($validator->errors()->any()) {
                Log::warning('StoreStoreRequest: validation FAILED', [
                    'autosave'        => $this->input('autosave'),
                    'is_autosave_mode'=> $isAutosave ? 1 : 0,
                    'autostore_id'    => $this->input('autostore_id'),
                    'shipping_method' => $this->input('shipping_method'),
                    'available_days'  => $this->input('available_days'),
                    'errors'          => $validator->errors()->toArray(),
                ]);
            } else {
                Log::info('StoreStoreRequest: validation PASSED', [
                    'autosave'        => $this->input('autosave'),
                    'is_autosave_mode'=> $isAutosave ? 1 : 0,
                    'shipping_method' => $this->input('shipping_method'),
                ]);
            }
        });
    }

    private function timingOpenRule(string $timingKey): array
    {
        return [
            'nullable',
            'string',
            function ($attribute, $value, $fail) use ($timingKey) {
                preg_match('/' . preg_quote($timingKey, '/') . '\.(\d+)\.open/', $attribute, $matches);

                $index = $matches[1] ?? null;

                if ($index !== null) {
                    $timingArray = $this->input($timingKey);
                    $item = $timingArray[$index] ?? null;

                    if (is_array($item)) {
                        $statusBool = !empty($item['status']);
                        $val = trim((string) $value);

                        if ($statusBool && $val === '') {
                            $fail('Opening time is required when status is true.');
                        }

                        if (!$statusBool && $val !== '') {
                            $fail('Opening time must be empty when status is false.');
                        }
                    }
                }
            },
        ];
    }

    private function timingCloseRule(string $timingKey): array
    {
        return [
            'nullable',
            'string',
            function ($attribute, $value, $fail) use ($timingKey) {
                preg_match('/' . preg_quote($timingKey, '/') . '\.(\d+)\.close/', $attribute, $matches);

                $index = $matches[1] ?? null;

                if ($index !== null) {
                    $timingArray = $this->input($timingKey);
                    $item = $timingArray[$index] ?? null;

                    if (is_array($item)) {
                        $statusBool = !empty($item['status']);
                        $val = trim((string) $value);

                        if ($statusBool && $val === '') {
                            $fail('Closing time is required when status is true.');
                        }

                        if (!$statusBool && $val !== '') {
                            $fail('Closing time must be empty when status is false.');
                        }
                    }
                }
            },
        ];
    }
}
