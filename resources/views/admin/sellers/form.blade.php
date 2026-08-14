@extends('layouts.admin.app', ['page' => $menuAdmin['seller_management']['active'] ?? "", 'sub_page' => $menuAdmin['seller_management']['route']['add_sellers']['sub_active'] ?? "" ])

@section('title', (!empty($seller)) ? __('labels.edit_seller') : __('labels.add_seller'))

@section('header_data')
    @php
        $page_title = __('labels.sellers');
        $page_pretitle = (!empty($seller)) ? __('labels.edit_seller') : __('labels.add_seller');
    @endphp
@endsection

@php
    $breadcrumbs = [
        ['title' => __('labels.home'), 'url' => route('admin.dashboard')],
        ['title' => __('labels.sellers'), 'url' => route('admin.sellers.index')],
        ['title' => (!empty($seller)) ? __('labels.edit_seller') : __('labels.add_seller'), 'url' => null],
    ];

    $firstNameVal = '';
    $lastNameVal = '';
    if (!empty($seller) && isset($seller->user->name)) {
        $nameParts = explode(' ', trim($seller->user->name), 2);
        $firstNameVal = $nameParts[0] ?? '';
        $lastNameVal = $nameParts[1] ?? '';
    }
@endphp

@section('admin-content')
    <div class="page-wrapper">
        @include('components.page_header', ['title' => (!empty($seller)) ? __('labels.edit_seller') : __('labels.add_seller'), 'step' => 2])

        <!-- BEGIN PAGE BODY -->
        <div class="page-body">
            <div class="container-xl">
                <div class="row g-5">
                    <div class="col-sm-2 d-none d-lg-block">
                        <div class="sticky-top">
                            <h3>{{ __('labels.menu') }}</h3>
                            <nav class="nav nav-vertical nav-pills" id="pills">
                                <a class="nav-link active" href="#pills-owner">Owner Information</a>
                                <a class="nav-link" href="#pills-store">Store & Location</a>
                                <a class="nav-link" href="#pills-bank">Banking & Payouts</a>
                                <a class="nav-link" href="#pills-documents">{{ __('labels.business_documents') }}</a>
                                <a class="nav-link" href="#pills-status">{{ __('labels.status_and_metadata') }}</a>
                            </nav>
                        </div>
                    </div>
                    <div class="col-sm" data-bs-spy="scroll" data-bs-target="#pills" data-bs-offset="0">
                        <div class="row row-cards">
                            <div class="col-12">
                                <form
                                    action="{{ (!empty($seller)) ? route('admin.sellers.update',['id' => $seller->id]) : route('admin.sellers.store') }}"
                                    class="form-submit" method="post" enctype="multipart/form-data">
                                    @csrf

                                    <!-- 1. Owner Information (Saved to Users Table) -->
                                    <div class="card mb-4" id="pills-owner">
                                        <div class="card-header">
                                            <h4 class="card-title">Owner's Personal Data</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">First Name</label>
                                                        <input type="text"
                                                               class="form-control @error('first_name') is-invalid @enderror"
                                                               name="first_name"
                                                               placeholder="Enter First Name"
                                                               value="{{ old('first_name', $firstNameVal) }}"/>
                                                        @error('first_name')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">Last Name</label>
                                                        <input type="text"
                                                               class="form-control @error('last_name') is-invalid @enderror"
                                                               name="last_name"
                                                               placeholder="Enter Last Name"
                                                               value="{{ old('last_name', $lastNameVal) }}"/>
                                                        @error('last_name')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">{{ __('labels.email') }}</label>
                                                        <input type="text"
                                                               class="form-control @error('email') is-invalid @enderror"
                                                               name="email"
                                                               placeholder="{{ __('labels.enter_email_address') }}"
                                                               value="{{ old('email', !empty($seller) ? ($seller->user->email ?? '') : '') }}"
                                                            {{!empty($seller) ? "readonly disabled" : ""}}/>
                                                        @error('email')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">Telephone Number (Mobile)</label>
                                                        <input type="tel"
                                                               class="form-control @error('mobile') is-invalid @enderror"
                                                               id="mobile" name="mobile"
                                                               placeholder="{{ __('labels.enter_mobile_number') }}"
                                                               value="{{ old('mobile', !empty($seller) ? ($seller->user->mobile ?? '') : '') }}" {{!empty($seller) ? "readonly disabled" : ""}}/>
                                                        @error('mobile')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            @if(empty($seller))
                                                <div class="mb-3">
                                                    <label class="form-label required">{{ __('labels.password') }}</label>
                                                    <div class="input-group mb-2">
                                                        <input type="password"
                                                               class="form-control @error('password') is-invalid @enderror"
                                                               name="password"
                                                               placeholder="{{ __('labels.enter_password') }}"
                                                               autocomplete="off" id="password"/>
                                                        <span class="input-group-text">
                                                            <a href="#" class="link-secondary" title="Show password" id="password-toggle" data-bs-toggle="tooltip">Show</a>
                                                        </span>
                                                        <button class="btn password-button" type="button">
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="icon icon-tabler icons-tabler-outline icon-tabler-sparkles m-0">
                                                                <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
                                                                <path d="M16 18a2 2 0 0 1 2 2a2 2 0 0 1 2 -2a2 2 0 0 1 -2 -2a2 2 0 0 1 -2 2zm0 -12a2 2 0 0 1 2 2a2 2 0 0 1 2 -2a2 2 0 0 1 -2 -2a2 2 0 0 1 -2 2zm-7 12a6 6 0 0 1 6 -6a6 6 0 0 1 -6 -6a6 6 0 0 1 -6 6a6 6 0 0 1 6 6z"/>
                                                            </svg>
                                                        </button>
                                                    </div>
                                                    @error('password')
                                                    <div class="invalid-feedback d-block">{{ $message }}</div>
                                                    @enderror
                                                </div>
                                            @endif

                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.country') }} <span class="text-muted small">(Optional)</span></label>
                                                <select class="form-select @error('country') is-invalid @enderror"
                                                        name="country"
                                                        id="select-countries" {{!empty($seller) && $seller->country ? "disabled" : ""}}>
                                                </select>
                                                <input type="hidden" id="selected-country"
                                                       value="{{!empty($seller) && $seller->country ? $seller->country : ""}}"/>
                                                @error('country')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div>

                                    <!-- 2. Store & Location Details -->
                                    <div class="card mb-4" id="pills-store">
                                        <div class="card-header">
                                            <h4 class="card-title">Store & Location Details</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">Store Name</label>
                                                        <input type="text"
                                                               class="form-control @error('name') is-invalid @enderror"
                                                               name="name"
                                                               placeholder="Enter Store Name"
                                                               value="{{ old('name', (!empty($seller) && $seller->stores && $seller->stores->first()) ? ($seller->stores->first()->name ?? '') : '') }}"/>
                                                        @error('name')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label required">VAT Number (Tax Number)</label>
                                                        <input type="text"
                                                               class="form-control @error('tax_number') is-invalid @enderror"
                                                               name="tax_number"
                                                               placeholder="Enter Mandatory VAT Number"
                                                               value="{{ old('tax_number', (!empty($seller) && $seller->stores && $seller->stores->first()) ? ($seller->stores->first()->tax_number ?? $seller->tax_number ?? '') : '') }}"/>
                                                        @error('tax_number')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label required">Physical Address</label>
                                                <input type="text"
                                                       class="form-control @error('address') is-invalid @enderror"
                                                       name="address"
                                                       placeholder="{{ __('labels.enter_address') }}"
                                                       value="{{ old('address', !empty($seller) ? ($seller->address ?? '') : '') }}"/>
                                                @error('address')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.city') }} <span class="text-muted small">(Optional)</span></label>
                                                        <input type="text"
                                                               class="form-control @error('city') is-invalid @enderror"
                                                               name="city"
                                                               placeholder="{{ __('labels.enter_city') }}"
                                                               value="{{ old('city', !empty($seller) ? ($seller->city ?? '') : '') }}"/>
                                                        @error('city')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.landmark') }} <span class="text-muted small">(Optional)</span></label>
                                                        <input type="text"
                                                               class="form-control @error('landmark') is-invalid @enderror"
                                                               name="landmark"
                                                               placeholder="{{ __('labels.enter_landmark') }}"
                                                               value="{{ old('landmark', !empty($seller) ? ($seller->landmark ?? '') : '') }}"/>
                                                        @error('landmark')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.state') }} <span class="text-muted small">(Optional)</span></label>
                                                        <input type="text"
                                                               class="form-control @error('state') is-invalid @enderror"
                                                               name="state"
                                                               placeholder="{{ __('labels.enter_state') }}"
                                                               value="{{ old('state', !empty($seller) ? ($seller->state ?? '') : '') }}"/>
                                                        @error('state')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.zipcode') }} <span class="text-muted small">(Optional)</span></label>
                                                        <input type="text"
                                                               class="form-control @error('zipcode') is-invalid @enderror"
                                                               name="zipcode"
                                                               placeholder="{{ __('labels.enter_zipcode') }}"
                                                               value="{{ old('zipcode', !empty($seller) ? ($seller->zipcode ?? '') : '') }}"/>
                                                        @error('zipcode')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.latitude') }} <span class="text-muted small">(Optional)</span></label>
                                                        <input type="text"
                                                               class="form-control @error('latitude') is-invalid @enderror"
                                                               name="latitude"
                                                               placeholder="Enter Latitude"
                                                               value="{{ old('latitude', !empty($seller) ? ($seller->latitude ?? '') : '') }}"/>
                                                        @error('latitude')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="mb-3">
                                                        <label class="form-label">{{ __('labels.longitude') }} <span class="text-muted small">(Optional)</span></label>
                                                        <input type="text"
                                                               class="form-control @error('longitude') is-invalid @enderror"
                                                               name="longitude"
                                                               placeholder="Enter Longitude"
                                                               value="{{ old('longitude', !empty($seller) ? ($seller->longitude ?? '') : '') }}"/>
                                                        @error('longitude')
                                                        <div class="invalid-feedback">{{ $message }}</div>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- 3. Banking & Stripe Details -->
                                    <div class="card mb-4" id="pills-bank">
                                        <div class="card-header">
                                            <h4 class="card-title">Banking & Payout Details</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label class="form-label required">IBAN Number</label>
                                                <input type="text"
                                                       class="form-control @error('iban_number') is-invalid @enderror"
                                                       name="iban_number"
                                                       placeholder="e.g. IT60X0542811101000000123456"
                                                       value="{{ old('iban_number', (!empty($seller) && $seller->stores && $seller->stores->first()) ? ($seller->stores->first()->iban_number ?? $seller->iban_number ?? '') : '') }}"/>
                                                @error('iban_number')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label required">Stripe Number</label>
                                                <input type="text"
                                                       class="form-control @error('stripe_number') is-invalid @enderror"
                                                       name="stripe_number"
                                                       placeholder="e.g. acct_1N9xABC123XYZ"
                                                       value="{{ old('stripe_number', (!empty($seller) && $seller->stores && $seller->stores->first()) ? ($seller->stores->first()->stripe_number ?? $seller->stripe_number ?? '') : '') }}"/>
                                                @error('stripe_number')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div>

                                    <!-- 4. Business Documents -->
                                    <div class="card mb-4" id="pills-documents">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.business_documents') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.business_license') }} <span class="text-muted small">(Optional)</span></label>
                                                <x-filepond_image name="business_license"
                                                                  imageUrl="{{ !empty($seller) ? ($seller->business_license ?? null) : null }}"/>
                                                @error('business_license')
                                                <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.articles_of_incorporation') }} <span class="text-muted small">(Optional)</span></label>
                                                <x-filepond_image name="articles_of_incorporation"
                                                                  imageUrl="{{ !empty($seller) ? ($seller->articles_of_incorporation ?? null) : null }}"/>
                                                @error('articles_of_incorporation')
                                                <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.national_identity_card') }}</label>
                                                <x-filepond_image name="national_identity_card"
                                                                  imageUrl="{{ !empty($seller) ? ($seller->national_identity_card ?? null) : null }}"/>
                                                @error('national_identity_card')
                                                <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.authorized_signature') }}</label>
                                                <x-filepond_image name="authorized_signature"
                                                                  imageUrl="{{ !empty($seller) ? ($seller->authorized_signature ?? null) : null }}"/>
                                                @error('authorized_signature')
                                                <div class="text-danger mt-2">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div>

                                    <!-- 5. Status & Metadata -->
                                    <div class="card mb-4" id="pills-status">
                                        <div class="card-header">
                                            <h4 class="card-title">{{ __('labels.status_and_metadata') }}</h4>
                                        </div>
                                        <div class="card-body">
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.verification_status') }}</label>
                                                <select class="form-select @error('verification_status') is-invalid @enderror"
                                                        name="verification_status">
                                                    <option value="approved" {{ old('verification_status', !empty($seller) ? ($seller->verification_status ?? '') : '') == 'approved' ? 'selected' : '' }}>
                                                        {{ __('labels.approved') }}
                                                    </option>
                                                    <option value="not_approved" {{ old('verification_status', !empty($seller) ? ($seller->verification_status ?? '') : '') == 'not_approved' ? 'selected' : '' }}>
                                                        {{ __('labels.not_approved') }}
                                                    </option>
                                                </select>
                                                @error('verification_status')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">{{ __('labels.metadata') }} <span class="text-muted small">(Optional)</span></label>
                                                <textarea class="form-control @error('metadata') is-invalid @enderror"
                                                          name="metadata"
                                                          placeholder="{{ __('labels.enter_metadata_json') }}">{{ old('metadata', !empty($seller) ? ($seller->metadata ?? '') : '') }}</textarea>
                                                @error('metadata')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label required">{{ __('labels.visibility_status') }}</label>
                                                <select class="form-select @error('visibility_status') is-invalid @enderror"
                                                        name="visibility_status">
                                                    <option value="visible" {{ old('visibility_status', !empty($seller) ? ($seller->visibility_status ?? '') : '') == 'visible' ? 'selected' : '' }}>
                                                        {{ __('labels.visible') }}
                                                    </option>
                                                    <option value="draft" {{ old('visibility_status', !empty($seller) ? ($seller->visibility_status ?? '') : '') == 'draft' ? 'selected' : '' }}>
                                                        {{ __('labels.draft') }}
                                                    </option>
                                                </select>
                                                @error('visibility_status')
                                                <div class="invalid-feedback">{{ $message }}</div>
                                                @enderror
                                            </div>
                                        </div>
                                    </div>

                                    <div class="card-footer text-end">
                                        <div class="d-flex">
                                            <button type="submit"
                                                    class="btn btn-primary ms-auto">{{(!empty($seller)) ? __('labels.edit_seller') : __('labels.add_seller')}}</button>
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
@endsection
