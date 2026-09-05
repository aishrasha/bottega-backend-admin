@extends('layouts.no-head-foot')

@section('title', 'Stripe Connect Failed')

@section('content')
    <div class="container container-tight py-4">
        <div class="text-center mb-4">
            <!-- <a href="." class="navbar-brand navbar-brand-autodark">
                <img src="{{ !empty($systemSettings['logo']) ? $systemSettings['logo'] : asset('logos/hyper-local-logo.png') }}"
                     alt="{{ $systemSettings['appName'] ?? 'App' }}" width="150px">
            </a> -->
        </div>

        <div class="card card-md">
            <div class="card-body text-center">
                <div class="mb-3" style="font-size: 60px;">
                    <i class="ti ti-circle-x text-danger"></i>
                </div>
                <h2 class="h2 mb-2 text-danger">Connection Failed</h2>
                <p class="text-muted mb-4 fs-3 fw-medium">
                    {{ $message ?? 'You have not connected to Express, please try again later.' }}
                </p>

                <!-- <div>
                    <a href="{{ route('seller.dashboard') }}" class="btn btn-secondary">
                        <i class="ti ti-arrow-left me-1"></i> Back to Dashboard
                    </a>
                </div> -->
            </div>
        </div>
    </div>
@endsection
