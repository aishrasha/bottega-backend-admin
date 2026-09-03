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

                                            <!-- Category Field Hidden for Sellers (Managed via Admin Panel) -->
                                            <input type="hidden" name="category_id" value="{{ old('category_id', $store->category_id ?? '') }}">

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

                                            <!-- Coordinates positioned directly below map/address -->
                                            <div class="row mt-3 mb-3">
                                                <div class="col-md-6">
                                                    <div class="mb-3 mb-md-0">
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
                                                    <div>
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
                                                    placeholder="e.g. Near Central Market"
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

                                            <div class="mb-4">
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

                                            <!-- Opening Hours Field & Weekly Schedule Builder -->
                                            <div class="mb-4">
                                                <div class="d-flex justify-content-between align-items-center mb-2 flex-wrap gap-2">
                                                    <div>
                                                        <label class="form-label required fw-bold mb-0" style="color: #0f172a; font-size: 15px;">{{ __('labels.opening_hours') }}</label>
                                                        <small class="text-muted d-block">Select operating hours below to customize store schedule:</small>
                                                    </div>
                                                    <button type="button" class="btn btn-sm btn-outline-primary shadow-sm" id="btn-copy-timing-monday">
                                                        <i class="ti ti-copy me-1"></i> Copy Monday to All Days
                                                    </button>
                                                </div>
                                                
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

                                                <!-- Available Days & Delivery Schedule Section -->
                                                <div class="mb-4 p-3 border rounded shadow-sm" style="background-color: #ffffff; border-color: #cbd5e1 !important;">
                                                    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-3">
                                                        <div>
                                                            <label class="form-label required fw-bold mb-0" style="color: #0f172a; font-size: 15px;">Available Days & Delivery Schedule</label>
                                                            <small class="text-muted d-block">Configure operating days and add custom delivery / pickup time slots per day:</small>
                                                        </div>
                                                        <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 fw-bold mt-2 mt-md-0" id="btn-copy-delivery-monday">
                                                            <i class="ti ti-copy me-1"></i> Copy All Days
                                                        </button>
                                                    </div>

                                                    @php
                                                         $rawAvailableDays = old('available_days', $store->available_days ?? []);
                                                         if (is_string($rawAvailableDays)) {
                                                             $decodedDays = json_decode($rawAvailableDays, true);
                                                             if (is_array($decodedDays)) {
                                                                 $rawAvailableDays = $decodedDays;
                                                             }
                                                         }

                                                         $availDaysMap = [];
                                                         if (is_array($rawAvailableDays)) {
                                                             foreach ($rawAvailableDays as $key => $item) {
                                                                 if (is_array($item)) {
                                                                     $dayName = strtolower($item['day'] ?? (is_string($key) ? $key : ''));
                                                                     $availDaysMap[$dayName] = $item;
                                                                 } elseif (is_string($item)) {
                                                                     $availDaysMap[strtolower(trim($item))] = ['status' => true, 'open' => '00:00', 'close' => '23:59'];
                                                                 }
                                                             }
                                                         }
                                                     @endphp

                                                    <div class="table-responsive">
                                                        <table class="table table-sm align-middle mb-0" id="delivery-schedule-table">
                                                            <thead>
                                                                <tr style="background-color: #f1f5f9; border-bottom: 2px solid #cbd5e1;">
                                                                    <th style="width: 130px; color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">DAY</th>
                                                                    <th style="width: 140px; color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">DELIVERY STATUS</th>
                                                                    <th style="color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px;">DELIVERY TIME SLOTS</th>
                                                                    <th style="width: 130px; color: #1e293b; font-weight: 700; text-transform: uppercase; font-size: 12px; padding: 10px; text-align: right;">ACTION</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                 @foreach ($daysMap as $dayKey => $dayLabel)
                                                                    @php
                                                                        $dayConfig = $availDaysMap[$dayKey] ?? [];
                                                                        $isClosed = isset($dayConfig['closed']) ? (bool)$dayConfig['closed'] : (isset($dayConfig['status']) ? !((bool)$dayConfig['status']) : false);
                                                                        $isOpen = !$isClosed;
                                                                        $openTime = $isOpen ? ($dayConfig['open'] ?? ($dayConfig['open_time'] ?? '00:00')) : '';
                                                                        $closeTime = $isOpen ? ($dayConfig['close'] ?? ($dayConfig['close_time'] ?? '23:59')) : '';
                                                                        $index = $loop->index;

                                                                        $daySlots = $dayConfig['slots'] ?? [];
                                                                        if (empty($daySlots) && $isOpen && $openTime && $closeTime) {
                                                                            $daySlots = [['open' => $openTime, 'close' => $closeTime]];
                                                                        }

                                                                        $primarySlot = $daySlots[0] ?? ['open' => $openTime, 'close' => $closeTime];
                                                                        $primaryOpen = $isOpen ? ($primarySlot['open'] ?? $primarySlot['start'] ?? '00:00') : '';
                                                                        $primaryClose = $isOpen ? ($primarySlot['close'] ?? $primarySlot['end'] ?? '23:59') : '';

                                                                        $extraSlots = array_slice($daySlots, 1);
                                                                    @endphp
                                                                    <tr id="avail_row_{{ $dayKey }}">
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9; vertical-align: top;">
                                                                            <span style="color: #0f172a !important; font-weight: 700 !important; font-size: 14px; display: inline-block; margin-top: 4px;">{{ $dayLabel }}</span>
                                                                            <input type="hidden" name="available_days[{{ $index }}][day]" value="{{ $dayKey }}">
                                                                        </td>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9; vertical-align: top;">
                                                                            <div class="form-check form-switch mb-0" style="margin-top: 4px;">
                                                                                <input type="hidden" name="available_days[{{ $index }}][status]" id="avail_status_input_{{ $dayKey }}" value="{{ $isOpen ? '1' : '0' }}">
                                                                                <input class="form-check-input available-day-toggle" type="checkbox" id="avail_day_toggle_{{ $index }}" data-day-key="{{ $dayKey }}" data-index="{{ $index }}" {{ $isOpen ? 'checked' : '' }}>
                                                                                <label class="form-check-label small avail-day-toggle-label" style="color: #0f172a; font-weight: 600;" for="avail_day_toggle_{{ $index }}">{{ $isOpen ? 'Active' : 'Inactive' }}</label>
                                                                            </div>
                                                                        </td>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9;">
                                                                            <div class="day-slots-container" id="day_slots_container_{{ $dayKey }}">
                                                                                <div class="d-flex align-items-center gap-2 mb-2 slot-row-item">
                                                                                    <input type="time" class="form-control form-control-sm avail-time-start" name="available_days[{{ $index }}][open]" id="avail_open_input_{{ $dayKey }}" data-day-key="{{ $dayKey }}" value="{{ $primaryOpen }}" {{ $isOpen ? '' : 'disabled' }} style="max-width: 140px; background-color: #ffffff;">
                                                                                    <span class="fw-semibold text-muted small">to</span>
                                                                                    <input type="time" class="form-control form-control-sm avail-time-end" name="available_days[{{ $index }}][close]" id="avail_close_input_{{ $dayKey }}" data-day-key="{{ $dayKey }}" value="{{ $primaryClose }}" {{ $isOpen ? '' : 'disabled' }} style="max-width: 140px; background-color: #ffffff;">
                                                                                </div>
                                                                                @if ($isOpen && !empty($extraSlots))
                                                                                    @foreach ($extraSlots as $extraIdx => $extraSlot)
                                                                                        @php
                                                                                            $sStart = $extraSlot['open'] ?? $extraSlot['start'] ?? '12:00';
                                                                                            $sEnd = $extraSlot['close'] ?? $extraSlot['end'] ?? '14:00';
                                                                                            $slotUid = $dayKey . '_' . $loop->index . '_' . rand(100, 999);
                                                                                        @endphp
                                                                                        <div class="d-flex align-items-center gap-2 mb-2 extra-slot-item">
                                                                                            <input type="time" class="form-control form-control-sm" name="available_days[{{ $index }}][slots][{{ $slotUid }}][open]" value="{{ $sStart }}" style="max-width: 140px; background-color: #ffffff;">
                                                                                            <span class="fw-semibold text-muted small">to</span>
                                                                                            <input type="time" class="form-control form-control-sm" name="available_days[{{ $index }}][slots][{{ $slotUid }}][close]" value="{{ $sEnd }}" style="max-width: 140px; background-color: #ffffff;">
                                                                                            <button type="button" class="btn btn-sm btn-icon btn-outline-danger remove-extra-slot-btn ms-1" title="Remove slot">
                                                                                                <i class="ti ti-x"></i>
                                                                                            </button>
                                                                                        </div>
                                                                                    @endforeach
                                                                                @endif
                                                                            </div>
                                                                        </td>
                                                                        <td style="padding: 10px; border-bottom: 1px solid #f1f5f9; vertical-align: top; text-align: right;">
                                                                            <button type="button" class="btn btn-outline-success btn-sm rounded-pill btn-add-day-slot" data-day-key="{{ $dayKey }}" data-day-index="{{ $index }}" {{ $isOpen ? '' : 'disabled' }}>
                                                                                <i class="ti ti-plus me-1"></i> Add Slot
                                                                            </button>
                                                                        </td>
                                                                    </tr>
                                                                @endforeach
                                                            </tbody>
                                                        </table>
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
                                        <div class="card-body">
                                            <!-- <div class="mb-3">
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
                                          </div> -->
                                    </div>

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

            // 5. Available Delivery Schedule Toggle Handler
            const availToggles = document.querySelectorAll('.available-day-toggle');
            availToggles.forEach(toggle => {
                toggle.addEventListener('change', function() {
                    const dayKey = this.dataset.dayKey;
                    const statusInput = document.getElementById(`avail_status_input_${dayKey}`);
                    const openInput = document.getElementById(`avail_open_input_${dayKey}`);
                    const closeInput = document.getElementById(`avail_close_input_${dayKey}`);
                    const label = this.nextElementSibling;

                    if (this.checked) {
                        if (statusInput) statusInput.value = '1';
                        if (label) label.textContent = 'Active';
                        if (openInput) {
                            openInput.disabled = false;
                            if (!openInput.value) openInput.value = '00:00';
                        }
                        if (closeInput) {
                            closeInput.disabled = false;
                            if (!closeInput.value) closeInput.value = '23:59';
                        }
                    } else {
                        if (statusInput) statusInput.value = '0';
                        if (label) label.textContent = 'Inactive';
                        if (openInput) {
                            openInput.disabled = true;
                            openInput.value = '';
                        }
                        if (closeInput) {
                            closeInput.disabled = true;
                            closeInput.value = '';
                        }
                    }
                });
            });

            // 4b. Copy Monday's Weekly Opening Hours to All Days Handler
            const btnCopyTimingMon = document.getElementById('btn-copy-timing-monday');
            if (btnCopyTimingMon) {
                btnCopyTimingMon.addEventListener('click', function() {
                    const monOpenInput = document.getElementById('open_input_monday');
                    const monCloseInput = document.getElementById('close_input_monday');
                    const monOpen = monOpenInput ? monOpenInput.value : '08:00';
                    const monClose = monCloseInput ? monCloseInput.value : '19:00';

                    const monToggle = document.getElementById('day_toggle_0');
                    const isMonActive = monToggle ? monToggle.checked : true;

                    const days = ['tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
                    days.forEach((dayKey, idx) => {
                        const index = idx + 1;
                        const toggle = document.getElementById(`day_toggle_${index}`);
                        const statusInput = document.getElementById(`status_input_${dayKey}`);
                        const openInput = document.getElementById(`open_input_${dayKey}`);
                        const closeInput = document.getElementById(`close_input_${dayKey}`);

                        if (toggle) {
                            toggle.checked = isMonActive;
                            const label = toggle.nextElementSibling;
                            if (label) label.textContent = isMonActive ? 'Open' : 'Closed';
                        }
                        if (statusInput) statusInput.value = isMonActive ? '1' : '0';
                        if (openInput) {
                            openInput.value = isMonActive ? monOpen : '';
                            openInput.disabled = !isMonActive;
                        }
                        if (closeInput) {
                            closeInput.value = isMonActive ? monClose : '';
                            closeInput.disabled = !isMonActive;
                        }
                    });
                });
            }

            // 6. Copy Monday's Delivery Schedule & All Slots to All Days Handler
            const btnCopyDeliveryMon = document.getElementById('btn-copy-delivery-monday');
            if (btnCopyDeliveryMon) {
                btnCopyDeliveryMon.addEventListener('click', function() {
                    const monOpenInput = document.getElementById('avail_open_input_monday');
                    const monCloseInput = document.getElementById('avail_close_input_monday');
                    const monOpen = monOpenInput ? monOpenInput.value : '00:00';
                    const monClose = monCloseInput ? monCloseInput.value : '23:59';

                    const monToggle = document.getElementById('avail_day_toggle_0');
                    const isMonActive = monToggle ? monToggle.checked : true;

                    // Collect all extra slots from Monday
                    const monContainer = document.getElementById('day_slots_container_monday');
                    const monExtraSlots = [];
                    if (monContainer) {
                        monContainer.querySelectorAll('.extra-slot-item').forEach(item => {
                            const startInput = item.querySelector('input[name*="[open]"], input[name*="[start]"]');
                            const endInput = item.querySelector('input[name*="[close]"], input[name*="[end]"]');
                            if (startInput && endInput) {
                                monExtraSlots.push({
                                    start: startInput.value,
                                    end: endInput.value
                                });
                            }
                        });
                    }

                    const days = ['tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
                    days.forEach((dayKey, idx) => {
                        const index = idx + 1;
                        const toggle = document.getElementById(`avail_day_toggle_${index}`);
                        const statusInput = document.getElementById(`avail_status_input_${dayKey}`);
                        const openInput = document.getElementById(`avail_open_input_${dayKey}`);
                        const closeInput = document.getElementById(`avail_close_input_${dayKey}`);
                        const container = document.getElementById(`day_slots_container_${dayKey}`);

                        if (toggle) {
                            toggle.checked = isMonActive;
                            const label = toggle.nextElementSibling;
                            if (label) label.textContent = isMonActive ? 'Active' : 'Inactive';
                        }
                        if (statusInput) statusInput.value = isMonActive ? '1' : '0';
                        if (openInput) {
                            openInput.value = isMonActive ? monOpen : '';
                            openInput.disabled = !isMonActive;
                        }
                        if (closeInput) {
                            closeInput.value = isMonActive ? monClose : '';
                            closeInput.disabled = !isMonActive;
                        }

                        if (container) {
                            // Remove existing extra slots
                            container.querySelectorAll('.extra-slot-item').forEach(el => el.remove());

                            // Clone Monday's extra slots if active
                            if (isMonActive && monExtraSlots.length > 0) {
                                monExtraSlots.forEach(slot => {
                                    const uniqueId = Date.now() + Math.floor(Math.random() * 100000);
                                    const slotHtml = `
                                        <div class="d-flex align-items-center gap-2 mb-2 extra-slot-item">
                                            <input type="time" class="form-control form-control-sm" name="available_days[${index}][slots][${uniqueId}][open]" value="${slot.start}" style="max-width: 140px; background-color: #ffffff;">
                                            <span class="fw-semibold text-muted small">to</span>
                                            <input type="time" class="form-control form-control-sm" name="available_days[${index}][slots][${uniqueId}][close]" value="${slot.end}" style="max-width: 140px; background-color: #ffffff;">
                                            <button type="button" class="btn btn-sm btn-icon btn-outline-danger remove-extra-slot-btn ms-1" title="Remove slot">
                                                <i class="ti ti-x"></i>
                                            </button>
                                        </div>
                                    `;
                                    container.insertAdjacentHTML('beforeend', slotHtml);
                                });
                            }
                        }
                    });
                });
            }

            // 7. Dynamic + Add Slot Handler per Day
            document.querySelectorAll('.btn-add-day-slot').forEach(btn => {
                btn.addEventListener('click', function() {
                    const dayKey = this.dataset.dayKey;
                    const dayIndex = this.dataset.dayIndex;
                    const container = document.getElementById(`day_slots_container_${dayKey}`);
                    if (!container) return;

                    const uniqueId = Date.now() + Math.floor(Math.random() * 1000);
                    const slotHtml = `
                        <div class="d-flex align-items-center gap-2 mb-2 extra-slot-item">
                            <input type="time" class="form-control form-control-sm" name="available_days[${dayIndex}][slots][${uniqueId}][open]" value="12:00" style="max-width: 140px; background-color: #ffffff;">
                            <span class="fw-semibold text-muted small">to</span>
                            <input type="time" class="form-control form-control-sm" name="available_days[${dayIndex}][slots][${uniqueId}][close]" value="14:00" style="max-width: 140px; background-color: #ffffff;">
                            <button type="button" class="btn btn-sm btn-icon btn-outline-danger remove-extra-slot-btn ms-1" title="Remove slot">
                                <i class="ti ti-x"></i>
                            </button>
                        </div>
                    `;
                    container.insertAdjacentHTML('beforeend', slotHtml);
                });
            });

            document.addEventListener('click', function(e) {
                const removeBtn = e.target.closest('.remove-extra-slot-btn');
                if (removeBtn) {
                    const slotRow = removeBtn.closest('.extra-slot-item');
                    if (slotRow) slotRow.remove();
                }
            });

            // Initialize state
            toggleDeliveryFields();
            toggleCostTypeFields();
        });
    </script>
@endpush
