@php
    $metadata = is_array($store->metadata) ? $store->metadata : (json_decode($store->metadata ?? '{}', true) ?: []);
    $payoutsEnabled = !empty($metadata['stripe_payouts_enabled']);
    $hasStripeAccount = !empty($store->stripe_number);
@endphp
<div class="d-inline-flex flex-wrap align-items-center gap-1">
    <a href="{{ route('seller.stores.configuration', ['id' => $store->id]) }}" class="btn btn-sm btn-info me-1" title="Store Configuration">
        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none"
             stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
             class="icon icon-tabler icons-tabler-outline icon-tabler-tool me-1">
            <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
            <path d="M7 10h3v-3l-3.5 -3.5a6 6 0 0 1 8 8l6 6a2 2 0 0 1 -3 3l-6 -6a6 6 0 0 1 -8 -8l3.5 3.5"/>
        </svg>
        Config
    </a>

    @if ($payoutsEnabled)
        <a href="{{ route('seller.stores.stripe.dashboard', $store->id) }}" target="_blank" class="btn btn-sm btn-success me-1" title="Your store is connected to Stripe Express">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="icon me-1"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M5 12l5 5l10 -10" /></svg>
            Store Connected
        </a>
    @else
        <a href="{{ route('seller.stores.stripe.onboarding', $store->id) }}" class="btn btn-sm btn-warning text-dark me-1" title="Connect Stripe Express Payout Account">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" fill="none" stroke-linecap="round" stroke-linejoin="round" class="icon me-1"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M10 14a3.5 3.5 0 0 0 5 0l4 -4a3.5 3.5 0 0 0 -5 -5l-.5 .5" /><path d="M14 10a3.5 3.5 0 0 0 -5 0l-4 4a3.5 3.5 0 0 0 5 5l.5 -.5" /></svg>
            Connect Express
        </a>
    @endif
</div>
