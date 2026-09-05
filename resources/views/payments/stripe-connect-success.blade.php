@extends('layouts.no-head-foot')

@section('title', 'Stripe Connect Success')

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
                    <i class="ti ti-circle-check text-success"></i>
                </div>
                <h2 class="h2 mb-2 text-success">Stripe Express Connected!</h2>
                <p class="text-muted mb-4">Your account is connected successfully. Redirecting to Express Dashboard...</p>
                
                <div class="mb-3">
                    <div class="spinner-border text-primary" role="status"></div>
                </div>

                <!-- <div>
                    <a href="{{ $dashboard_url ?? route('seller.dashboard') }}" class="btn btn-primary">
                        <i class="ti ti-external-link me-1"></i> Go to Dashboard
                    </a>
                </div> -->
            </div>
        </div>
    </div>

    <!-- @if(!empty($dashboard_url))
        <script>
            setTimeout(function() {
                window.location.href = "{{ $dashboard_url }}";
            }, 2000);
        </script>
    @endif -->
@endsection
