@extends('layouts.seller.app', [
    'page' => $menuSeller['stores']['active'] ?? '',
])

@section('title', __('labels.add_store'))

@section('header_data')
    @php
        $page_title = __('labels.add_store');
    @endphp
@endsection

@php
    $breadcrumbs = [
        ['title' => __('labels.home'), 'url' => route('seller.dashboard')],
        ['title' => __('labels.stores'), 'url' => route('seller.stores.index')],
        ['title' => __('labels.add_store'), 'url' => ''],
    ];
@endphp

@section('seller-content')
    <div class="page-wrapper">
        @include('components.page_header', [
            'title' => empty($store) ? 'Register New Store' : 'Update ' . $store->name . ' Store',
            'step' => 2,
        ])

        <!-- BEGIN PAGE BODY -->
        <!-- resources/views/admin/sellers/form.blade.php -->
        <div class="page-body">
            <div class="container-xl">
                <div class="row g-5">
                    <div class="col-sm-2 d-none d-lg-block">
                        <div class="sticky-top">
                            <h3>{{ __('labels.menu') }}</h3>
                            {{-- <nav class="nav nav-vertical nav-pills" id="pills">
                                <a class="nav-link" href="#pills-basic">{{ __('labels.basic_details') }}</a>
                                <a class="nav-link" href="#pills-location">{{ __('labels.location_details') }}</a>
                                <a class="nav-link" href="#pills-logos">{{ __('labels.logo_and_banner') }}</a>
                                <a class="nav-link" href="#pills-documents">{{ __('labels.business_documents') }}</a>
                                <a class="nav-link" href="#pills-bank">{{ __('labels.bank_details') }}</a>
                                <a class="nav-link" href="#pills-shipping">{{ __('labels.shipping_details') }}</a>
                            </nav> --}}
                            <nav class="nav nav-vertical nav-pills" id="pills">
                                <a class="nav-link active" href="#pills-basic">
                                    {{ __('labels.store_identity') }}
                                </a>
                                <a class="nav-link" href="#pills-location">
                                    {{ __('labels.location_and_operations') }}
                                </a>
                            </nav>
                        </div>
                    </div>
                    <div class="col-sm" data-bs-spy="scroll" data-bs-target="#pills" data-bs-offset="0">
                        <div class="row row-cards">
                            <div class="col-12">
                                <form
                                    action="{{ empty($store) ? route('seller.stores.store') : route('seller.stores.update', $store->id ?? '') }}"
                                    class="form-submit" method="post" enctype="multipart/form-data">
                                    @csrf
                                    <!-- Basic Details -->
                                    <div class="card mb-4" id="pills-basic">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.basic_details') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.store_name') }}</label>
                                                <input type="text" class="form-control" name="name"
                                                    placeholder="{{ __('labels.enter_store_name') }}"
                                                    value="{{ old('name', $store->name ?? '') }} " />
                                            </div>

                                            <!-- Store Logo / Signage Photo (Required) -->
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.store_logo') }}</label>
                                                <x-filepond_image name="store_logo"
                                                    imageUrl="{{ $store->store_logo ?? null }}" />
                                                @error('store_logo')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <!-- Product Category Dropdown (Required) -->
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.product_category') }}</label>
                                                <select name="category_id" class="form-select">
                                                    <option value="">{{ __('labels.select_category') }}</option>
                                                    @if (isset($categories) && count($categories) > 0)
                                                        @foreach ($categories as $category)
                                                            <option value="{{ $category->id }}"
                                                                {{ old('category_id', $store->category_id ?? '') == $category->id ? 'selected' : '' }}>
                                                                {{ $category->title }}
                                                            </option>
                                                        @endforeach
                                                    @endif
                                                </select>
                                                @error('category_id')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <!-- Short Description (Optional, max 150 chars) -->
                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.short_description') }}</label>
                                                <textarea name="short_description" class="form-control" maxlength="150" rows="2"
                                                    placeholder="{{ __('labels.enter_short_description') }}">{{ old('short_description', $store->short_description ?? '') }}</textarea>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Location Details -->
                                    <div class="card mb-4" id="pills-location">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.location_details') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div id="autocomplete-container" class="form-row" style="display: none;"></div>
                                            <div class="alert alert-info"> {{ __('messages.select_zone_message') }}</div>
                                            <div id="map"></div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.country') }}</label>
                                                <select class="form-select" name="country" id="select-countries">
                                                </select>
                                                <input type="hidden" id="selected-country"
                                                    value="{{ !empty($store) && $store->country ? $store->country : '' }}" />
                                                @error('country')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.address') }}</label>
                                                <input type="text" class="form-control" name="address" id="address"
                                                    placeholder="{{ __('labels.enter_address') }}"
                                                    value="{{ old('address', $store->address ?? '') }}" />
                                                @error('address')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.landmark') }}</label>
                                                <input type="text" class="form-control" name="landmark" id="landmark"
                                                    placeholder="{{ __('labels.enter_landmark') }}"
                                                    value="{{ old('landmark', $store->landmark ?? '') }}" />
                                                @error('landmark')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.city') }}</label>
                                                <input type="text" class="form-control" name="city" id="city"
                                                    placeholder="{{ __('labels.enter_city') }}"
                                                    value="{{ old('city', $store->city ?? '') }}" />
                                                @error('city')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.state') }}</label>
                                                <input type="text" class="form-control" name="state" id="state"
                                                    placeholder="{{ __('labels.enter_state') }}"
                                                    value="{{ old('state', $store->state ?? '') }}" />
                                                @error('state')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.zipcode') }}</label>
                                                <input type="text" class="form-control" name="zipcode" id="zipcode"
                                                    placeholder="{{ __('labels.enter_zipcode') }}"
                                                    value="{{ old('zipcode', $store->zipcode ?? '') }}" />
                                                @error('zipcode')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.contact_number') }}</label>
                                                <input type="number" min="0" class="form-control"
                                                    name="contact_number" id="mobile"
                                                    placeholder="{{ __('labels.enter_mobile_number') }}"
                                                    value="{{ old('contact_number', $store->contact_number ?? '') }}" />
                                                @error('contact_number')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">{{ __('labels.latitude') }}</label>
                                                        <input type="text" class="form-control" name="latitude"
                                                            id="latitude"
                                                            placeholder="{{ __('labels.enter_latitude') }}"
                                                            value="{{ old('latitude', $store->latitude ?? '') }}" />
                                                        @error('latitude')
                                                            <div class="text-danger mt-2">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">{{ __('labels.longitude') }}</label>
                                                        <input type="text" class="form-control" name="longitude"
                                                            id="longitude"
                                                            placeholder="{{ __('labels.enter_longitude') }}"
                                                            value="{{ old('longitude', $store->longitude ?? '') }}" />
                                                        @error('longitude')
                                                            <div class="text-danger mt-2">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Opening Hours Field & Weekly Schedule Builder -->
                                            <div class="mb-4">
                                                <label class="form-label required fw-bold" style="color: #0f172a; font-size: 15px;">{{ __('labels.opening_hours') }}</label>
                                                <small class="text-muted d-block mb-2">Select operating hours below to customize store schedule (Open days require opening & closing times):</small>
                                                
                                                @error('timing')
                                                    <div class="text-danger mb-2 small fw-semibold">{{ $message }}</div>
                                                @enderror
                                                @error('timing.*.open')
                                                    <div class="text-danger mb-2 small fw-semibold">{{ $message }}</div>
                                                @enderror
                                                @error('timing.*.close')
                                                    <div class="text-danger mb-2 small fw-semibold">{{ $message }}</div>
                                                @enderror

                                                <div class="card border p-3 shadow-sm" style="background-color: #ffffff; border-color: #cbd5e1 !important;">
                                                    <div class="table-responsive">
                                                        <table class="table table-sm table-hover align-middle mb-0">
                                                            <thead>
                                                                <tr style="background-color: #f1f5f9; border-bottom: 2px solid #cbd5e1;">
                                                                    <th style="width: 140px; color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">DAY</th>
                                                                    <th style="width: 110px; color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">STATUS</th>
                                                                    <th style="color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">OPENING TIME</th>
                                                                    <th style="color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">CLOSING TIME</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody id="schedule-table-body">
                                                                @php
                                                                    $daysMap = [
                                                                        'monday'    => 'Monday',
                                                                        'tuesday'   => 'Tuesday',
                                                                        'wednesday' => 'Wednesday',
                                                                        'thursday'  => 'Thursday',
                                                                        'friday'    => 'Friday',
                                                                        'saturday'  => 'Saturday',
                                                                        'sunday'    => 'Sunday'
                                                                    ];
                                                                    $savedTiming = old('timing', $store->timing ?? []);
                                                                    
                                                                    $timingMap = [];
                                                                    if (is_array($savedTiming)) {
                                                                        foreach ($savedTiming as $key => $item) {
                                                                            if (is_array($item)) {
                                                                                $dayName = strtolower($item['day'] ?? (is_string($key) ? $key : ''));
                                                                                $timingMap[$dayName] = $item;
                                                                            }
                                                                        }
                                                                    }
                                                                @endphp
                                                                @foreach ($daysMap as $dayKey => $dayLabel)
                                                                    @php
                                                                        $dayConfig = $timingMap[$dayKey] ?? [];
                                                                        $isClosed = isset($dayConfig['closed']) ? (bool)$dayConfig['closed'] : (isset($dayConfig['status']) && ($dayConfig['status'] === false || $dayConfig['status'] === '0' || $dayConfig['status'] === 'closed'));
                                                                        $isOpen = !$isClosed;
                                                                        $openTime = $isOpen ? ($dayConfig['open'] ?? ($dayConfig['open_time'] ?? '08:00')) : '';
                                                                        $closeTime = $isOpen ? ($dayConfig['close'] ?? ($dayConfig['close_time'] ?? '19:00')) : '';
                                                                        $index = $loop->index;
                                                                    @endphp
                                                                    <tr>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9;">
                                                                            <span style="color: #0f172a !important; font-weight: 700 !important; font-size: 14px; display: inline-block;">{{ $dayLabel }}</span>
                                                                            <input type="hidden" name="timing[{{ $index }}][day]" value="{{ $dayKey }}">
                                                                        </td>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9;">
                                                                            <div class="form-check form-switch mb-0">
                                                                                <input type="hidden" name="timing[{{ $index }}][status]" id="status_input_{{ $dayKey }}" value="{{ $isOpen ? '1' : '0' }}">
                                                                                <input type="hidden" name="timing[{{ $index }}][closed]" id="closed_input_{{ $dayKey }}" value="1" {{ $isOpen ? 'disabled' : '' }}>
                                                                                <input class="form-check-input schedule-day-toggle" type="checkbox" id="day_toggle_{{ $index }}" data-day-key="{{ $dayKey }}" data-index="{{ $index }}" {{ $isOpen ? 'checked' : '' }}>
                                                                                <label class="form-check-label small day-toggle-label" style="color: #0f172a; font-weight: 600;" for="day_toggle_{{ $index }}">{{ $isOpen ? 'Open' : 'Closed' }}</label>
                                                                            </div>
                                                                        </td>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9;">
                                                                            <input type="time" class="form-control form-control-sm schedule-time-start" name="timing[{{ $index }}][open]" id="open_input_{{ $dayKey }}" data-day-key="{{ $dayKey }}" value="{{ $openTime }}" {{ $isOpen ? 'required' : 'disabled' }}>
                                                                        </td>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9;">
                                                                            <input type="time" class="form-control form-control-sm schedule-time-end" name="timing[{{ $index }}][close]" id="close_input_{{ $dayKey }}" data-day-key="{{ $dayKey }}" value="{{ $closeTime }}" {{ $isOpen ? 'required' : 'disabled' }}>
                                                                        </td>
                                                                    </tr>
                                                                @endforeach
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="mb-4">
                                                <label
                                                    class="form-label required fw-bold" style="color: #0f172a; font-size: 15px;">{{ __('labels.shipping_method') }}</label>
                                                <div class="p-3 border rounded bg-light-lt">
                                                    <label class="form-check form-check-inline mb-2 me-4">
                                                        <input class="form-check-input shipping-method-radio" type="radio"
                                                            name="shipping_method" value="delivery"
                                                            {{ old('shipping_method', $store->shipping_method ?? 'delivery') === 'delivery' ? 'checked' : '' }}>
                                                        <span class="form-check-label fw-semibold" style="color: #0f172a;">{{ __('labels.delivery') }} (Home Delivery)</span>
                                                    </label>
                                                    <label class="form-check form-check-inline mb-2 me-4">
                                                        <input class="form-check-input shipping-method-radio" type="radio"
                                                            name="shipping_method" value="pickup"
                                                            {{ old('shipping_method', $store->shipping_method ?? 'delivery') === 'pickup' ? 'checked' : '' }}>
                                                        <span class="form-check-label fw-semibold" style="color: #0f172a;">{{ __('labels.pickup') }} (In-store Collection Only)</span>
                                                    </label>

                                                    <label class="form-check form-check-inline mb-2">
                                                        <input class="form-check-input shipping-method-radio"
                                                            type="radio" name="shipping_method" value="both"
                                                            {{ old('shipping_method', $store->shipping_method ?? 'both') === 'both' ? 'checked' : '' }}>
                                                        <span class="form-check-label fw-semibold" style="color: #0f172a;">
                                                            {{ __('labels.both') ?? 'Both' }} (Delivery & Collection)</span>
                                                    </label>
                                                </div>
                                            </div>

                                            <div id="delivery-fields-container"
                                                style="display: {{ in_array(old('shipping_method', $store->shipping_method ?? 'delivery'), ['delivery', 'both']) ? 'block' : 'none' }};">
                                                
                                                <!-- Maximum Delivery Radius with Presets -->
                                                <div class="mb-4 p-3 border rounded shadow-sm" style="background-color: #ffffff; border-color: #cbd5e1 !important;">
                                                    <label
                                                        class="form-label required fw-bold" style="color: #0f172a;">{{ __('labels.delivery_radius_km') }}</label>
                                                    <div class="mb-2">
                                                        <span class="text-muted small me-2">Quick Select Radius:</span>
                                                        <div class="btn-group btn-group-sm" role="group" id="radius-preset-group">
                                                            <button type="button" class="btn btn-outline-primary radius-preset-btn" data-radius="1">1 km</button>
                                                            <button type="button" class="btn btn-outline-primary radius-preset-btn" data-radius="3">3 km</button>
                                                            <button type="button" class="btn btn-outline-primary radius-preset-btn" data-radius="5">5 km</button>
                                                            <button type="button" class="btn btn-outline-primary radius-preset-btn" data-radius="10">10 km</button>
                                                            <button type="button" class="btn btn-outline-secondary radius-preset-btn active" data-radius="custom">Customized</button>
                                                        </div>
                                                    </div>
                                                    <div class="input-group">
                                                        <input type="number" step="any" min="0"
                                                            class="form-control" name="delivery_radius" id="delivery_radius_input"
                                                            placeholder="{{ __('labels.enter_delivery_radius') }}"
                                                            value="{{ old('delivery_radius', $store->delivery_radius ?? '') }}" />
                                                        <span class="input-group-text fw-bold">KM</span>
                                                    </div>
                                                    @error('delivery_radius')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- Available Days Section -->
                                                <div class="mb-4 p-3 border rounded shadow-sm" style="background-color: #ffffff; border-color: #cbd5e1 !important;">
                                                    <label class="form-label required fw-bold" style="color: #0f172a;">Available Days</label>
                                                    <p class="text-muted small mb-2">Click to toggle the days your store is available / operates:</p>
                                                    
                                                    @php
                                                        $rawAvailableDays = old('available_days', $store->available_days ?? ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday']);
                                                        if (is_string($rawAvailableDays)) {
                                                            $decodedDays = json_decode($rawAvailableDays, true);
                                                            if (is_array($decodedDays)) {
                                                                $rawAvailableDays = $decodedDays;
                                                            }
                                                        }

                                                        $savedAvailableDays = [];
                                                        if (is_array($rawAvailableDays)) {
                                                            foreach ($rawAvailableDays as $item) {
                                                                if (is_string($item)) {
                                                                    $savedAvailableDays[] = strtolower(trim($item));
                                                                } elseif (is_array($item)) {
                                                                    $dayName = $item['day'] ?? null;
                                                                    $isClosed = isset($item['closed']) ? (bool)$item['closed'] : (isset($item['status']) && ($item['status'] === false || $item['status'] === '0' || $item['status'] === 'closed'));
                                                                    if (!empty($dayName) && !$isClosed) {
                                                                        $savedAvailableDays[] = strtolower(trim((string)$dayName));
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    @endphp
                                                    <div class="d-flex flex-wrap gap-2" id="delivery-days-selector">
                                                        @foreach ($daysMap as $dayKey => $dayLabel)
                                                            @php
                                                                $isDaySelected = in_array($dayKey, $savedAvailableDays);
                                                            @endphp
                                                            <div class="form-check form-check-inline delivery-day-badge p-0 me-1 mb-1">
                                                                <input class="form-check-input d-none delivery-day-cb" type="checkbox" 
                                                                    name="available_days[]" id="del_day_{{ $dayKey }}" 
                                                                    value="{{ $dayKey }}" {{ $isDaySelected ? 'checked' : '' }}>
                                                                <label class="btn {{ $isDaySelected ? 'btn-primary' : 'btn-outline-secondary' }} btn-sm px-3 py-2 rounded-pill delivery-day-label" 
                                                                    for="del_day_{{ $dayKey }}" style="cursor: pointer; font-weight: 600;">
                                                                    <i class="ti ti-check me-1 day-check-icon" style="display: {{ $isDaySelected ? 'inline-block' : 'none' }};"></i>
                                                                    {{ $dayLabel }}
                                                                </label>
                                                            </div>
                                                        @endforeach
                                                    </div>
                                                </div>

                                                <!-- Time Slots Section -->
                                                <div class="mb-4 p-3 border rounded shadow-sm" style="background-color: #ffffff; border-color: #cbd5e1 !important;">
                                                    <label class="form-label required fw-bold" style="color: #0f172a;">Time Slots</label>
                                                    <p class="text-muted small mb-2">Select active time slots or add custom slots for store orders:</p>
                                                    
                                                    @php
                                                        $savedTimeSlots = old('time_slots', $store->time_slots ?? [
                                                            ['start' => '12:00', 'end' => '14:00'],
                                                            ['start' => '18:00', 'end' => '20:00']
                                                        ]);
                                                        
                                                        $normalizedSlots = [];
                                                        foreach ((array)$savedTimeSlots as $slot) {
                                                            if (is_array($slot) && isset($slot['start'], $slot['end'])) {
                                                                $normalizedSlots[] = ['start' => (string)$slot['start'], 'end' => (string)$slot['end']];
                                                            } elseif (is_string($slot) && str_contains($slot, '-')) {
                                                                [$s, $e] = explode('-', $slot, 2);
                                                                $normalizedSlots[] = ['start' => trim($s), 'end' => trim($e)];
                                                            }
                                                        }
                                                        if (empty($normalizedSlots)) {
                                                            $normalizedSlots = [
                                                                ['start' => '12:00', 'end' => '14:00'],
                                                                ['start' => '18:00', 'end' => '20:00']
                                                            ];
                                                        }
                                                    @endphp
                                                    
                                                    <div class="d-flex flex-wrap gap-2 mb-3" id="delivery-slots-wrapper">
                                                        @foreach ($normalizedSlots as $index => $slot)
                                                            <div class="form-check form-check-inline slot-pill-item p-0 me-1 mb-1" id="slot_item_{{ $index }}">
                                                                <input type="hidden" name="time_slots[{{ $index }}][start]" class="slot-start-val" value="{{ $slot['start'] }}">
                                                                <input type="hidden" name="time_slots[{{ $index }}][end]" class="slot-end-val" value="{{ $slot['end'] }}">
                                                                <input class="form-check-input d-none slot-cb" type="checkbox" 
                                                                    id="del_slot_{{ $index }}" 
                                                                    checked data-index="{{ $index }}">
                                                                <label class="btn btn-success btn-sm px-3 py-2 rounded-pill slot-label" 
                                                                    for="del_slot_{{ $index }}" style="cursor: pointer; font-weight: 600;">
                                                                    <i class="ti ti-clock me-1"></i>
                                                                    <span class="slot-text">{{ $slot['start'] }} - {{ $slot['end'] }}</span>
                                                                </label>
                                                            </div>
                                                        @endforeach
                                                    </div>

                                                    <div class="card p-3 bg-light-lt border-0 rounded" style="max-width: 480px;">
                                                        <label class="form-label small fw-bold mb-2" style="color: #334155;">Add Custom Time Slot:</label>
                                                        <div class="row g-2 align-items-center">
                                                            <div class="col-5">
                                                                <input type="time" class="form-control form-control-sm" id="new-slot-start" value="10:00">
                                                            </div>
                                                            <div class="col-2 text-center fw-bold" style="color: #64748b;">to</div>
                                                            <div class="col-5">
                                                                <input type="time" class="form-control form-control-sm" id="new-slot-end" value="12:00">
                                                            </div>
                                                            <div class="col-12 mt-2">
                                                                <button type="button" class="btn btn-sm btn-outline-success w-100 fw-bold" id="btn-add-slot">
                                                                    <i class="ti ti-plus me-1"></i> Add Custom Time Slot
                                                                </button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Minimum Order Preparation Time (minutes) -->
                                                <div class="mb-4 p-3 border rounded shadow-sm" style="background-color: #ffffff; border-color: #cbd5e1 !important;">
                                                    <label
                                                        class="form-label fw-bold" style="color: #0f172a;">{{ __('labels.order_prep_time') ?? 'Minimum Order Preparation Time' }}</label>
                                                    <div class="input-group" style="max-width: 300px;">
                                                        <input type="number" min="0" class="form-control"
                                                            name="order_preparation_time" placeholder="e.g. 15"
                                                            value="{{ old('order_preparation_time', $store->order_preparation_time ?? 15) }}" />
                                                        <span class="input-group-text fw-bold">Minutes</span>
                                                    </div>
                                                    @error('order_preparation_time')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- Shipping Cost Type (dropdown) -->
                                                <div class="mb-3">
                                                    <label
                                                        class="form-label required fw-bold" style="color: #0f172a;">{{ __('labels.shipping_cost_type') }}</label>
                                                    <select class="form-select" name="shipping_cost_type"
                                                        id="shipping_cost_type">
                                                        <option value="">{{ __('labels.select_shipping_cost_type') }}</option>
                                                        <option value="fixed"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'fixed' ? 'selected' : '' }}>
                                                            {{ __('labels.fixed_cost') }} (Fixed Price e.g. €3.90)</option>
                                                        <option value="radius_based"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'radius_based' ? 'selected' : '' }}>
                                                            {{ __('labels.radius_based_cost') }} (Variable Price based on distance)</option>
                                                        <option value="free_over_amount"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'free_over_amount' ? 'selected' : '' }}>
                                                            {{ __('labels.free_over_amount_cost') }} (Free Over Minimum Amount)</option>
                                                        <option value="free"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'free' ? 'selected' : '' }}>
                                                            Free Delivery</option>
                                                    </select>
                                                    @error('shipping_cost_type')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- fixed_delivery_charge -->
                                                <div class="mb-3 shipping-cost-input-group"
                                                    id="fixed-delivery-charge-group"
                                                    style="display: {{ old('shipping_cost_type', $store->shipping_cost_type ?? 'fixed') === 'fixed' ? 'block' : 'none' }};">
                                                    <label
                                                        class="form-label required fw-bold">{{ __('labels.fixed_delivery_charge') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="fixed_delivery_charge"
                                                        placeholder="{{ __('labels.enter_charge') }}"
                                                        value="{{ old('fixed_delivery_charge', $store->fixed_delivery_charge ?? '') }}" />
                                                    @error('fixed_delivery_charge')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- per_km_charge -->
                                                <div class="mb-3 shipping-cost-input-group" id="per-km-charge-group"
                                                    style="display: {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'radius_based' ? 'block' : 'none' }};">
                                                    <label
                                                        class="form-label required">{{ __('labels.per_km_charge') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="per_km_charge"
                                                        placeholder="{{ __('labels.enter_charge_per_km') }}"
                                                        value="{{ old('per_km_charge', $store->per_km_charge ?? '') }}" />
                                                    @error('per_km_charge')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- minimum_order_amount -->
                                                <div class="mb-3 shipping-cost-input-group"
                                                    id="minimum-order-amount-group"
                                                    style="display: {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'free_over_amount' ? 'block' : 'none' }};">
                                                    <label
                                                        class="form-label required">{{ __('labels.minimum_order_amount') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="minimum_order_amount"
                                                        placeholder="{{ __('labels.enter_minimum_amount') }}"
                                                        value="{{ old('minimum_order_amount', $store->minimum_order_amount ?? '') }}" />
                                                    @error('minimum_order_amount')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>
                                            </div>
                                            {{-- <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.latitude') }}</label>
                                                        <input type="text" class="form-control" name="latitude"
                                                            id="latitude"
                                                            placeholder="{{ __('labels.enter_latitude') }}"
                                                            value="{{ old('latitude', $store->latitude ?? '') }}" />
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.longitude') }}</label>
                                                        <input type="text" class="form-control" name="longitude"
                                                            id="longitude"
                                                            placeholder="{{ __('labels.enter_longitude') }}"
                                                            value="{{ old('longitude', $store->longitude ?? '') }}" />
                                                    </div>
                                                </div>
                                            </div> --}}
                                        </div>
                                    </div>

                                    {{-- <div class="card mb-4" id="pills-logos">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.logo_and_banner') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.store_logo') }}</label>
                                                <x-filepond_image name="store_logo"
                                                    imageUrl="{{ $store->store_logo ?? null }}" />
                                                @error('store_logo')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.store_banner') }}</label>
                                                <x-filepond_image name="store_banner"
                                                    imageUrl="{{ $store->store_banner ?? null }}" />
                                                @error('store_banner')
                                                    <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div> --}}

                                    <!-- Business Documents -->
                                    {{-- <div class="card mb-4" id="pills-documents">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.business_documents') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.address_proof') }}</label>
                                                <x-filepond_image name="address_proof"
                                                    imageUrl="{{ $store->address_proof ?? null }}"
                                                    disabled="{{ !empty($store->address_proof) ? 'true' : 'false' }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.voided_check') }}</label>
                                                <x-filepond_image name="voided_check"
                                                    imageUrl="{{ $store->voided_check ?? null }}"
                                                    disabled="{{ !empty($store->voided_check) ? 'true' : 'false' }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.tax_name') }}</label>
                                                <input type="text" class="form-control" name="tax_name"
                                                    placeholder="{{ __('labels.enter_tax_name') }}"
                                                    value="{{ old('tax_name', $store->tax_name ?? '') }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.tax_number') }}</label>
                                                <input type="text" class="form-control" name="tax_number"
                                                    placeholder="{{ __('labels.enter_tax_number') }}"
                                                    value="{{ old('tax_number', $store->tax_number ?? '') }}" />
                                            </div>
                                        </div>
                                    </div> --}}

                                    <!-- Bank Details -->
                                    {{-- <div class="card mb-4" id="pills-bank">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.bank_details') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.bank_name') }}</label>
                                                <input type="text" class="form-control" name="bank_name"
                                                    placeholder="{{ __('labels.enter_bank_name') }}"
                                                    value="{{ old('bank_name', $store->bank_name ?? '') }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.bank_branch_code') }}</label>
                                                <input type="text" class="form-control" name="bank_branch_code"
                                                    placeholder="{{ __('labels.enter_bank_branch_code') }}"
                                                    value="{{ old('bank_branch_code', $store->bank_branch_code ?? '') }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.account_holder_name') }}</label>
                                                <input type="text" class="form-control" name="account_holder_name"
                                                    placeholder="{{ __('labels.enter_account_holder_name') }}"
                                                    value="{{ old('account_holder_name', $store->account_holder_name ?? '') }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.account_number') }}</label>
                                                <input type="number" min="0" class="form-control"
                                                    name="account_number"
                                                    placeholder="{{ __('labels.enter_account_number') }}"
                                                    value="{{ old('account_number', $store->account_number ?? '') }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.routing_number') }}</label>
                                                <input type="number" min="0" class="form-control"
                                                    name="routing_number"
                                                    placeholder="{{ __('labels.enter_routing_number') }}"
                                                    value="{{ old('routing_number', $store->routing_number ?? '') }}" />
                                            </div>
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.bank_account_type') }}</label>
                                                <select class="form-select" name="bank_account_type">
                                                    @foreach ($bankAccountTypes as $accountType)
                                                        <option value="{{ $accountType }}"
                                                            {{ !empty($store) && $store->bank_account_type === $accountType ? 'selected' : '' }}>
                                                            {{ $accountType }}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                    </div> --}}

                                    <!-- Shipping Details -->
                                    {{-- <div class="card mb-4" id="pills-shipping">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.shipping_details') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <!-- Shipping Method (radio) -->
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.shipping_method') }}</label>
                                                <div>
                                                    <label class="form-check form-check-inline">
                                                        <input class="form-check-input" type="radio"
                                                            name="shipping_method" value="delivery"
                                                            {{ old('shipping_method', $store->shipping_method ?? 'delivery') === 'delivery' ? 'checked' : '' }}>
                                                        <span class="form-check-label">{{ __('labels.delivery') }}</span>
                                                    </label>
                                                    <label class="form-check form-check-inline">
                                                        <input class="form-check-input" type="radio"
                                                            name="shipping_method" value="pickup"
                                                            {{ old('shipping_method', $store->shipping_method ?? 'delivery') === 'pickup' ? 'checked' : '' }}>
                                                        <span class="form-check-label">{{ __('labels.pickup') }}</span>
                                                    </label>
                                                </div>
                                            </div>

                                            <div id="delivery-fields-container"
                                                style="display: {{ old('shipping_method', $store->shipping_method ?? 'delivery') === 'delivery' ? 'block' : 'none' }};">
                                                <!-- Delivery Radius -->
                                                <div class="mb-3">
                                                    <label
                                                        class="form-label required">{{ __('labels.delivery_radius_km') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="delivery_radius"
                                                        placeholder="{{ __('labels.enter_delivery_radius') }}"
                                                        value="{{ old('delivery_radius', $store->delivery_radius ?? '') }}" />
                                                    @error('delivery_radius')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- Shipping Cost Type (dropdown) -->
                                                <div class="mb-3">
                                                    <label
                                                        class="form-label required">{{ __('labels.shipping_cost_type') }}</label>
                                                    <select class="form-select" name="shipping_cost_type"
                                                        id="shipping_cost_type">
                                                        <option value="fixed"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? 'fixed') === 'fixed' ? 'selected' : '' }}>
                                                            {{ __('labels.fixed_cost') }}</option>
                                                        <option value="radius_based"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'radius_based' ? 'selected' : '' }}>
                                                            {{ __('labels.radius_based_cost') }}</option>
                                                        <option value="free_over_amount"
                                                            {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'free_over_amount' ? 'selected' : '' }}>
                                                            {{ __('labels.free_over_amount_cost') }}</option>
                                                    </select>
                                                    @error('shipping_cost_type')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- fixed_delivery_charge -->
                                                <div class="mb-3 shipping-cost-input-group"
                                                    id="fixed-delivery-charge-group"
                                                    style="display: {{ old('shipping_cost_type', $store->shipping_cost_type ?? 'fixed') === 'fixed' ? 'block' : 'none' }};">
                                                    <label
                                                        class="form-label required">{{ __('labels.fixed_delivery_charge') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="fixed_delivery_charge"
                                                        placeholder="{{ __('labels.enter_charge') }}"
                                                        value="{{ old('fixed_delivery_charge', $store->fixed_delivery_charge ?? '') }}" />
                                                    @error('fixed_delivery_charge')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- per_km_charge -->
                                                <div class="mb-3 shipping-cost-input-group" id="per-km-charge-group"
                                                    style="display: {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'radius_based' ? 'block' : 'none' }};">
                                                    <label
                                                        class="form-label required">{{ __('labels.per_km_charge') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="per_km_charge"
                                                        placeholder="{{ __('labels.enter_charge_per_km') }}"
                                                        value="{{ old('per_km_charge', $store->per_km_charge ?? '') }}" />
                                                    @error('per_km_charge')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>

                                                <!-- minimum_order_amount -->
                                                <div class="mb-3 shipping-cost-input-group"
                                                    id="minimum-order-amount-group"
                                                    style="display: {{ old('shipping_cost_type', $store->shipping_cost_type ?? '') === 'free_over_amount' ? 'block' : 'none' }};">
                                                    <label
                                                        class="form-label required">{{ __('labels.minimum_order_amount') }}</label>
                                                    <input type="number" step="any" min="0"
                                                        class="form-control" name="minimum_order_amount"
                                                        placeholder="{{ __('labels.enter_minimum_amount') }}"
                                                        value="{{ old('minimum_order_amount', $store->minimum_order_amount ?? '') }}" />
                                                    @error('minimum_order_amount')
                                                        <div class="text-danger mt-2">{{ $message }}</div>
                                                    @enderror
                                                </div>
                                            </div>
                                        </div>
                                    </div> --}}

                                    <div class="card-footer text-end">
                                        <div class="d-flex">
                                            <button type="submit"
                                                class="btn btn-primary ms-auto">{{ empty($store) ? 'Submit' : 'Update' }}</button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <style>
        #map {
            height: 400px;
            width: 100%;
            margin-bottom: 20px;
        }

        .form-row {
            margin-bottom: 8px;
        }

        /* Additional styles for the city selector inside map */
        #city-selector-card {
            background-color: #ffffff !important;
            color: #1e293b !important;
        }

        #city-selector-card p {
            color: #1e293b !important;
        }

        #city-selector-card gmp-place-autocomplete,
        #city-selector-card place-autocomplete-input,
        #place-autocomplete-input {
            width: 100% !important;
            background-color: #ffffff !important;
            color: #0f172a !important;
            --gmp-color-surface: #ffffff !important;
            --gmp-color-on-surface: #0f172a !important;
            --gmp-color-on-surface-variant: #64748b !important;
        }

        .pac-container {
            background-color: #ffffff !important;
            border: 1px solid #cbd5e1 !important;
            border-radius: 8px !important;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1) !important;
            z-index: 99999 !important;
        }

        .pac-item {
            color: #1e293b !important;
        }

        .pac-item .pac-item-query {
            color: #0f172a !important;
        }

        #infowindow-content .title {
            font-weight: bold;
        }

        #map #infowindow-content {
            display: inline;
        }
    </style>
@endsection
@push('scripts')
    <script
        src="https://maps.googleapis.com/maps/api/js?key={{ $googleApiKey }}&libraries=maps,places,marker&callback=initMap"
        async defer></script>
    <script src="{{ hyperAsset('assets/js/stores.js') }}"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // 1. Shipping Method Toggle
            const shippingMethodRadios = document.querySelectorAll('input[name="shipping_method"]');
            const deliveryFieldsContainer = document.getElementById('delivery-fields-container');

            function toggleDeliveryFields() {
                const selectedRadio = document.querySelector('input[name="shipping_method"]:checked');
                const selectedMethod = selectedRadio ? selectedRadio.value : 'delivery';
                const deliveryInputs = deliveryFieldsContainer ? deliveryFieldsContainer.querySelectorAll('input, select, textarea') : [];

                if (selectedMethod === 'pickup') {
                    if (deliveryFieldsContainer) deliveryFieldsContainer.style.display = 'none';
                    deliveryInputs.forEach(input => {
                        input.disabled = true;
                    });
                } else {
                    if (deliveryFieldsContainer) deliveryFieldsContainer.style.display = 'block';
                    deliveryInputs.forEach(input => {
                        input.disabled = false;
                    });
                }
            }

            shippingMethodRadios.forEach(radio => {
                radio.addEventListener('change', toggleDeliveryFields);
            });

            // 2. Shipping Cost Type Toggle
            const shippingCostTypeSelect = document.getElementById('shipping_cost_type');
            const costInputGroups = document.querySelectorAll('.shipping-cost-input-group');

            function toggleCostTypeFields() {
                if (!shippingCostTypeSelect) return;
                const selectedType = shippingCostTypeSelect.value;
                costInputGroups.forEach(group => {
                    group.style.display = 'none';
                });
                if (selectedType === 'fixed') {
                    const el = document.getElementById('fixed-delivery-charge-group');
                    if (el) el.style.display = 'block';
                } else if (selectedType === 'radius_based') {
                    const el = document.getElementById('per-km-charge-group');
                    if (el) el.style.display = 'block';
                } else if (selectedType === 'free_over_amount') {
                    const el = document.getElementById('minimum-order-amount-group');
                    if (el) el.style.display = 'block';
                } else if (selectedType === 'free') {
                    const el = document.getElementById('free-delivery-group');
                    if (el) el.style.display = 'block';
                }
            }

            if (shippingCostTypeSelect) {
                shippingCostTypeSelect.addEventListener('change', toggleCostTypeFields);
            }

            // 3. Delivery Radius Quick Preset Buttons
            const radiusButtons = document.querySelectorAll('.radius-preset-btn');
            const deliveryRadiusInput = document.getElementById('delivery_radius_input');

            radiusButtons.forEach(btn => {
                btn.addEventListener('click', function() {
                    radiusButtons.forEach(b => {
                        b.classList.remove('btn-primary', 'active');
                        b.classList.add('btn-outline-primary');
                    });
                    this.classList.remove('btn-outline-primary', 'btn-outline-secondary');
                    this.classList.add('btn-primary', 'active');

                    const radiusVal = this.getAttribute('data-radius');
                    if (radiusVal !== 'custom') {
                        if (deliveryRadiusInput) deliveryRadiusInput.value = radiusVal;
                    } else {
                        if (deliveryRadiusInput) {
                            deliveryRadiusInput.value = '';
                            deliveryRadiusInput.focus();
                        }
                    }
                });
            });

            // 4. Weekly Opening Hours Table Builder
            const scheduleToggles = document.querySelectorAll('.schedule-day-toggle');

            function updateTimingToggle() {
                scheduleToggles.forEach(toggle => {
                    const dayKey = toggle.getAttribute('data-day-key');
                    const statusInput = document.getElementById(`status_input_${dayKey}`);
                    const closedInput = document.getElementById(`closed_input_${dayKey}`);
                    const openInput = document.getElementById(`open_input_${dayKey}`);
                    const closeInput = document.getElementById(`close_input_${dayKey}`);
                    const label = toggle.nextElementSibling;

                    if (toggle.checked) {
                        if (statusInput) statusInput.value = '1';
                        if (closedInput) closedInput.disabled = true;
                        if (label) label.textContent = 'Open';
                        if (openInput) {
                            openInput.disabled = false;
                            openInput.required = true;
                            if (!openInput.value) openInput.value = '08:00';
                        }
                        if (closeInput) {
                            closeInput.disabled = false;
                            closeInput.required = true;
                            if (!closeInput.value) closeInput.value = '19:00';
                        }
                    } else {
                        if (statusInput) statusInput.value = '0';
                        if (closedInput) closedInput.disabled = false;
                        if (label) label.textContent = 'Closed';
                        if (openInput) {
                            openInput.disabled = true;
                            openInput.required = false;
                            openInput.value = '';
                        }
                        if (closeInput) {
                            closeInput.disabled = true;
                            closeInput.required = false;
                            closeInput.value = '';
                        }
                    }
                });
            }

            scheduleToggles.forEach(toggle => {
                toggle.addEventListener('change', updateTimingToggle);
            });

            // 5. Available Days Pill Toggle Handler
            const deliveryDayCbs = document.querySelectorAll('.delivery-day-cb');
            deliveryDayCbs.forEach(cb => {
                cb.addEventListener('change', function() {
                    const label = this.nextElementSibling;
                    const icon = label.querySelector('.day-check-icon');
                    if (this.checked) {
                        label.classList.remove('btn-outline-secondary');
                        label.classList.add('btn-primary');
                        if (icon) icon.style.display = 'inline-block';
                    } else {
                        label.classList.remove('btn-primary');
                        label.classList.add('btn-outline-secondary');
                        if (icon) icon.style.display = 'none';
                    }
                });
            });

            // 6. Time Slots Pill Toggle & Custom Slot Addition Handler
            const slotCbs = document.querySelectorAll('.slot-cb');
            slotCbs.forEach(cb => {
                cb.addEventListener('change', function() {
                    const itemContainer = this.closest('.slot-pill-item');
                    const startInput = itemContainer ? itemContainer.querySelector('.slot-start-val') : null;
                    const endInput = itemContainer ? itemContainer.querySelector('.slot-end-val') : null;
                    const label = this.nextElementSibling;
                    
                    if (this.checked) {
                        if (startInput) startInput.disabled = false;
                        if (endInput) endInput.disabled = false;
                        label.classList.remove('btn-outline-secondary');
                        label.classList.add('btn-success');
                    } else {
                        if (startInput) startInput.disabled = true;
                        if (endInput) endInput.disabled = true;
                        label.classList.remove('btn-success');
                        label.classList.add('btn-outline-secondary');
                    }
                });
            });

            const btnAddSlot = document.getElementById('btn-add-slot');
            if (btnAddSlot) {
                btnAddSlot.addEventListener('click', function() {
                    const startVal = document.getElementById('new-slot-start').value;
                    const endVal = document.getElementById('new-slot-end').value;
                    if (!startVal || !endVal) return;

                    const wrapper = document.getElementById('delivery-slots-wrapper');
                    if (!wrapper) return;

                    // Check if already exists
                    let exists = false;
                    wrapper.querySelectorAll('.slot-pill-item').forEach(item => {
                        const s = item.querySelector('.slot-start-val')?.value;
                        const e = item.querySelector('.slot-end-val')?.value;
                        if (s === startVal && e === endVal) {
                            exists = true;
                            const cb = item.querySelector('.slot-cb');
                            const startInput = item.querySelector('.slot-start-val');
                            const endInput = item.querySelector('.slot-end-val');
                            if (cb) cb.checked = true;
                            if (startInput) startInput.disabled = false;
                            if (endInput) endInput.disabled = false;
                            const label = item.querySelector('.slot-label');
                            if (label) {
                                label.classList.remove('btn-outline-secondary');
                                label.classList.add('btn-success');
                            }
                        }
                    });
                    if (exists) return;

                    const newIndex = Date.now();
                    const itemHtml = `
                        <div class="form-check form-check-inline slot-pill-item p-0 me-1 mb-1" id="slot_item_${newIndex}">
                            <input type="hidden" name="time_slots[${newIndex}][start]" class="slot-start-val" value="${startVal}">
                            <input type="hidden" name="time_slots[${newIndex}][end]" class="slot-end-val" value="${endVal}">
                            <input class="form-check-input d-none slot-cb" type="checkbox" 
                                id="del_slot_${newIndex}" checked data-index="${newIndex}">
                            <label class="btn btn-success btn-sm px-3 py-2 rounded-pill slot-label" 
                                for="del_slot_${newIndex}" style="cursor: pointer; font-weight: 600;">
                                <i class="ti ti-clock me-1"></i>
                                <span class="slot-text">${startVal} - ${endVal}</span>
                            </label>
                        </div>
                    `;
                    wrapper.insertAdjacentHTML('beforeend', itemHtml);

                    const newCb = document.getElementById(`del_slot_${newIndex}`);
                    if (newCb) {
                        newCb.addEventListener('change', function() {
                            const itemContainer = this.closest('.slot-pill-item');
                            const startInput = itemContainer ? itemContainer.querySelector('.slot-start-val') : null;
                            const endInput = itemContainer ? itemContainer.querySelector('.slot-end-val') : null;
                            const label = this.nextElementSibling;
                            if (this.checked) {
                                if (startInput) startInput.disabled = false;
                                if (endInput) endInput.disabled = false;
                                label.classList.remove('btn-outline-secondary');
                                label.classList.add('btn-success');
                            } else {
                                if (startInput) startInput.disabled = true;
                                if (endInput) endInput.disabled = true;
                                label.classList.remove('btn-success');
                                label.classList.add('btn-outline-secondary');
                            }
                        });
                    }
                });
            }

            // Initialize state
            toggleDeliveryFields();
            toggleCostTypeFields();
        });
    </script>
@endpush
