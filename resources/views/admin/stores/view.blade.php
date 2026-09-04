@extends('layouts.admin.app',  ['page' => $menuAdmin['stores']['active'] ?? ""])

@section('title', $store->name)

@section('header_data')
    @php
        $page_title = $store->name;
        $page_pretitle = __('labels.list');
    @endphp
@endsection

@php
    $breadcrumbs = [
        ['title' => __('labels.home'), 'url' => route('admin.dashboard')],
        ['title' => __('labels.stores'), 'url' => route('admin.sellers.store.index')],
        ['title' => $store->name, 'url' => null],
    ];
@endphp

@section('admin-content')
    <div class="page-wrapper">
        <!-- BEGIN PAGE HEADER -->
        <div class="page-header d-print-none">
            <div class="row g-2 align-items-center">
                <div class="col">
                    <h2 class="page-title text-capitalize">{{$store->name}} {{ __('labels.stores') }}</h2>
                    <x-breadcrumb :items="$breadcrumbs"/>
                </div>
            </div>
        </div>
        <div class="page-body">
            <div class="row row-cards">
                <div class="col-md-4">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h4 class="card-title">{{ __('labels.about') }}</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table mb-0" style="border: none;">
                                    <tbody>
                                    <tr>
                                        <td class="fw-bold border-0" style="width: 180px;">{{ __('labels.name') }}</td>
                                        <td class="border-0">{{ $store->name }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.store_category') }}</td>
                                        <td class="border-0">
                                            @if($store->category)
                                                <span class="badge bg-purple-lt p-2">{{ $store->category->title }}</span>
                                            @else
                                                <span class="text-muted">N/A</span>
                                            @endif
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.visibility_status') }}</td>
                                        <td class="border-0">
                                            <span
                                                class="badge p-2 bg-info-lt border border-info-subtle">{{ ucfirst(Str::replace("_", " ",$store->visibility_status->value)) }}</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.verification_status') }}</td>
                                        <td class="border-0">
                                            <span
                                                class="badge border p-2 {{ $store->verification_status->value === 'approved' ? 'bg-success-lt border-success-subtle' : 'bg-danger-lt border-danger-subtle' }}">
                                                {{ ucfirst(Str::replace("_", " ",$store->verification_status->value)) }}
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.fulfillment_type') }}</td>
                                        <td class="border-0">{{ ucfirst($store->fulfillment_type->value) }}</td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="card mb-4">
                        <div class="card-header">
                            <h4 class="card-title">{{ __('labels.contact_information') }}</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table mb-0" style="border: none;">
                                    <tbody>
                                    <tr>
                                        <td class="fw-bold border-0"
                                            style="width: 180px;">{{ __('labels.contact_email') }}</td>
                                        <td class="border-0">{{ $store->contact_email }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.contact_number') }}</td>
                                        <td class="border-0">{{ $store->contact_number }}</td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h4 class="card-title">{{ __('labels.location_details') }}</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table mb-0" style="border: none;">
                                    <tbody>
                                    <tr>
                                        <td class="fw-bold border-0"
                                            style="width: 180px;">{{ __('labels.address') }}</td>
                                        <td class="border-0">{{ $store->address }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.city') }}</td>
                                        <td class="border-0">{{ $store->city }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.state') }}</td>
                                        <td class="border-0">{{ $store->state }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.landmark') }}</td>
                                        <td class="border-0">{{ $store->landmark }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.zipcode') }}</td>
                                        <td class="border-0">{{ $store->zipcode }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.country') }}</td>
                                        <td class="border-0">{{ $store->country }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.country_code') }}</td>
                                        <td class="border-0">{{ $store->country_code }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.latitude') }}</td>
                                        <td class="border-0">{{ $store->latitude }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.longitude') }}</td>
                                        <td class="border-0">{{ $store->longitude }}</td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.delivery_zone_id') }}</td>
                                        <td class="border-0">{{ $store->delivery_zone_id }}</td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h4 class="card-title">{{ __('labels.operational_timing') }}</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table mb-0" style="border: none;">
                                    <tbody>
                                     <tr>
                                         <td class="fw-bold border-0"
                                             style="width: 180px;">{{ __('labels.timing') }}</td>
                                         <td class="border-0">{{ $store->store_timing ?? 'N/A' }}</td>
                                     </tr>

                                     <!-- Opening Hours -->
                                     @if(!empty($store->timing) && is_array($store->timing))
                                     <tr>
                                         <td class="fw-bold border-0" style="vertical-align: top;">Opening Hours</td>
                                         <td class="border-0">
                                             <ul class="list-unstyled mb-0 small">
                                                 @foreach($store->timing as $slot)
                                                     @if(is_array($slot))
                                                         <li>
                                                             <strong class="text-capitalize">{{ $slot['day'] ?? '' }}:</strong>
                                                             @if(!empty($slot['status']))
                                                                 <span class="text-success">{{ $slot['open'] ?? '' }} - {{ $slot['close'] ?? '' }}</span>
                                                             @else
                                                                 <span class="text-muted">Closed</span>
                                                             @endif
                                                         </li>
                                                     @endif
                                                 @endforeach
                                             </ul>
                                         </td>
                                     </tr>
                                     @endif

                                    <tr>
                                        <td class="fw-bold border-0">{{ __('labels.store_status') }}</td>
                                        <td class="border-0">
                                            @if($store->status === 'online')
                                                <span class="badge bg-success-lt text-uppercase p-2">
                                                    {{ __('labels.online') }}
                                                </span>
                                            @else
                                                <span class="badge bg-danger-lt text-uppercase p-2">
                                                    {{ __('labels.offline') }}
                                                </span>
                                            @endif
                                        </td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row row-cards">
                <div class="col-md-4">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h4 class="card-title">{{ __('labels.financial_bank_details') }}</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table mb-0" style="border: none;">
                                    <tbody>
                                     <tr>
                                         <td class="fw-bold border-0"
                                             style="width: 180px;">{{ __('labels.currency_code') }}</td>
                                         <td class="border-0">{{ $store->currency_code }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.tax_number') }}</td>
                                         <td class="border-0">{{ $store->tax_number ?: ($store->seller->tax_number ?? 'N/A') }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">IBAN Number</td>
                                         <td class="border-0">{{ $store->iban_number ?: ($store->seller->iban_number ?? 'N/A') }}</td>
                                     </tr>
                                     @if(!empty($store->stripe_number))
                                     <tr>
                                         <td class="fw-bold border-0">Stripe Account</td>
                                         <td class="border-0"><span class="badge bg-success-lt p-1">{{ $store->stripe_number }}</span></td>
                                     </tr>
                                     @endif
{{--
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.tax_name') }}</td>
                                         <td class="border-0">{{ $store->tax_name }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.tax_number') }}</td>
                                         <td class="border-0">{{ $store->tax_number }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.bank_name') }}</td>
                                         <td class="border-0">{{ $store->bank_name }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.bank_branch_code') }}</td>
                                         <td class="border-0">{{ $store->bank_branch_code }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.account_holder_name') }}</td>
                                         <td class="border-0">{{ $store->account_holder_name }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.account_number') }}</td>
                                         <td class="border-0">{{ $store->account_number }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.routing_number') }}</td>
                                         <td class="border-0">{{ $store->routing_number }}</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.bank_account_type') }}</td>
                                         <td class="border-0">{{ $store->bank_account_type }}</td>
                                     </tr>
--}}
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="card mb-4">
                        <div class="card-header">
                            <h4 class="card-title">{{ __('labels.shipping_delivery') }}</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table mb-0" style="border: none;">
                                    <tbody>
                                     <tr>
                                         <td class="fw-bold border-0"
                                             style="width: 180px;">{{ __('labels.shipping_method') }}</td>
                                         <td class="border-0 text-capitalize">{{ $store->shipping_method ?? 'delivery' }}</td>
                                     </tr>
                                     @if(in_array(($store->shipping_method ?? 'delivery'), ['delivery', 'both']))
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.delivery_radius_km') }}</td>
                                         <td class="border-0">{{ $store->delivery_radius }} KM</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">Order Prep Time</td>
                                         <td class="border-0">{{ $store->order_preparation_time ?? 15 }} Minutes</td>
                                     </tr>
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.shipping_cost_type') }}</td>
                                         <td class="border-0 text-capitalize">
                                             @if($store->shipping_cost_type === 'fixed')
                                                 {{ __('labels.fixed_cost') }}
                                             @elseif($store->shipping_cost_type === 'radius_based')
                                                 {{ __('labels.radius_based_cost') }}
                                             @elseif($store->shipping_cost_type === 'free_over_amount')
                                                 {{ __('labels.free_over_amount_cost') }}
                                             @elseif($store->shipping_cost_type === 'free')
                                                 Free Delivery
                                             @else
                                                 {{ $store->shipping_cost_type ?? 'N/A' }}
                                             @endif
                                         </td>
                                     </tr>
                                     @if($store->shipping_cost_type === 'fixed')
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.fixed_delivery_charge') }}</td>
                                         <td class="border-0">{{ $store->fixed_delivery_charge }}</td>
                                     </tr>
                                     @elseif($store->shipping_cost_type === 'radius_based')
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.per_km_charge') }}</td>
                                         <td class="border-0">{{ $store->per_km_charge }}</td>
                                     </tr>
                                     @elseif($store->shipping_cost_type === 'free_over_amount')
                                     <tr>
                                         <td class="fw-bold border-0">{{ __('labels.minimum_order_amount') }}</td>
                                         <td class="border-0">{{ $store->minimum_order_amount }}</td>
                                     </tr>
                                     @endif
                                     @endif

                                     <!-- Available Days -->
                                     @php
                                         $rawDays = $store->available_days ?? [];
                                         if (is_string($rawDays)) {
                                             $rawDays = json_decode($rawDays, true) ?: [];
                                         }
                                         $displayDays = [];
                                         if (is_array($rawDays)) {
                                             foreach ($rawDays as $d) {
                                                 if (is_string($d)) {
                                                     $displayDays[] = ucfirst($d);
                                                 } elseif (is_array($d) && !empty($d['day'])) {
                                                     $isClosed = isset($d['closed']) ? (bool)$d['closed'] : (isset($d['status']) && ($d['status'] === false || $d['status'] === '0' || $d['status'] === 'closed'));
                                                     if (!$isClosed) {
                                                         $displayDays[] = ucfirst($d['day']);
                                                     }
                                                 }
                                             }
                                         }
                                     @endphp
                                     @if(!empty($displayDays))
                                     <tr>
                                         <td class="fw-bold border-0" style="vertical-align: top;">Available Days</td>
                                         <td class="border-0">
                                             <div class="d-flex flex-wrap gap-1">
                                                 @foreach($displayDays as $dayName)
                                                     <span class="badge bg-blue-lt px-2 py-1">{{ $dayName }}</span>
                                                 @endforeach
                                             </div>
                                         </td>
                                     </tr>
                                     @endif

                                     <!-- Time Slots -->
                                     @php
                                         $rawSlots = $store->time_slots ?? [];
                                         if (is_string($rawSlots)) {
                                             $rawSlots = json_decode($rawSlots, true) ?: [];
                                         }
                                         $displaySlots = [];
                                         if (is_array($rawSlots)) {
                                             foreach ($rawSlots as $slot) {
                                                 if (is_array($slot) && isset($slot['start'], $slot['end'])) {
                                                     $displaySlots[] = $slot['start'] . ' - ' . $slot['end'];
                                                 } elseif (is_string($slot)) {
                                                     $displaySlots[] = $slot;
                                                 }
                                             }
                                         }
                                     @endphp
                                     @if(!empty($displaySlots))
                                     <tr>
                                         <td class="fw-bold border-0" style="vertical-align: top;">Time Slots</td>
                                         <td class="border-0">
                                             <div class="d-flex flex-wrap gap-1">
                                                 @foreach($displaySlots as $slotText)
                                                     <span class="badge bg-green-lt px-2 py-1">{{ $slotText }}</span>
                                                 @endforeach
                                             </div>
                                         </td>
                                     </tr>
                                     @endif
                                     </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-8">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="card mb-4">
                                <div class="card-header">
                                    <h4 class="card-title">{{ __('labels.logo') }}</h4>
                                </div>
                                <div class="card-body">
                                    <div class="d-flex justify-content-center align-items-center">
                                        <a href="{{ $store->store_logo }}" class="img-box-200px-h" target="_blank"
                                           data-fslightbox="gallery">
                                            <img src="{{$store->store_logo}}" alt="">
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card mb-4">
                                <div class="card-header">
                                    <h4 class="card-title">{{ __('labels.banner') }}</h4>
                                </div>
                                <div class="card-body">
                                    <div class="d-flex justify-content-center align-items-center">
                                        <a href="{{ $store->store_banner }}" class="img-box-200px-h" target="_blank"
                                           data-fslightbox="gallery">
                                            <img src="{{$store->store_banner}}" alt="">
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="card mb-4">
                                <div class="card-header">
                                    <h4 class="card-title">{{ __('labels.address_proof') }}</h4>
                                </div>
                                <div class="card-body">
                                    <div class="d-flex justify-content-center align-items-center">
                                        <a href="{{ $store->address_proof }}" class="img-box-200px-h" target="_blank"
                                           data-fslightbox="gallery">
                                            <img src="{{$store->address_proof}}" alt="">
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card mb-4">
                                <div class="card-header">
                                    <h4 class="card-title">{{ __('labels.voided_check') }}</h4>
                                </div>
                                <div class="card-body">
                                    <div class="d-flex justify-content-center align-items-center">
                                        <a href="{{ $store->voided_check }}" class="img-box-200px-h" target="_blank"
                                           data-fslightbox="gallery">
                                            <img src="{{$store->voided_check}}" alt="">
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            @if($verifyPermission ?? false)
                <div class="row row-cards">
                    <div class="col-md-12">
                        <div class="card mb-4">
                            <div class="card-header">
                                <h4 class="card-title">{{ __('labels.verify_account') }}</h4>
                            </div>
                            <div class="card-body">
                                <form method="post" action="{{route('admin.sellers.store.verify', $store->id)}}"
                                      class="form-submit">
                                    <div class="row">
                                        <div class="col-sm-4">
                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.store_category') }}</label>
                                                <select class="form-select" name="category_id">
                                                    <option value="">{{ __('labels.select_category') }}</option>
                                                    @foreach($categories as $category)
                                                        <option value="{{ $category->id }}" {{ (string)$category->id === (string)($store->category_id ?? '') ? 'selected' : '' }}>
                                                            {{ $category->title }}
                                                        </option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.verification_status') }}</label>
                                                <select class="form-select" name="verification_status">
                                                    <option value="">{{ __('labels.select_status') }}</option>
                                                    @foreach($verificationStatus as $status)
                                                        <option
                                                            value="{{$status}}" {{$status === $store->verification_status->value ? "selected" : ""}}>{{ ucfirst(Str::replace("_", " ",$status))}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <div class="mb-3">
                                                <label
                                                    class="form-label required">{{ __('labels.visibility_status') }}</label>
                                                <select class="form-select" name="visibility_status">
                                                    <option value="">{{ __('labels.select_status') }}</option>
                                                    @foreach($visibilityStatus as $vStatus)
                                                        <option
                                                            value="{{$vStatus}}" {{$vStatus === $store->visibility_status->value ? "selected" : ""}}>{{ ucfirst(Str::replace("_", " ",$vStatus))}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-end">
                                        <button type="submit" class="btn btn-primary">{{ __('labels.submit') }}</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            @endif
        </div>
    </div>
@endsection
