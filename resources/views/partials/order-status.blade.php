@php
    $rawStatus = is_object($status) && method_exists($status, 'value') ? $status->value : (string)$status;

    $displayStatus = match($rawStatus) {
        'collected', 'COLLECTED' => 'out for delivery',
        default => \Illuminate\Support\Str::replace("_", " ", $rawStatus)
    };

    $badgeClass = match($rawStatus) {
        'delivered' => 'bg-success text-white',
        'cancelled', 'rejected', 'failed' => 'bg-danger text-white',
        'collected', 'out_for_delivery', 'preparing', 'accepted', 'accepted_by_seller' => 'bg-info text-white',
        'awaiting_store_response', 'pending' => 'bg-warning text-dark',
        default => 'bg-secondary text-white'
    };
@endphp
<div>
    <span class="badge {{ $badgeClass }} text-uppercase px-2 py-1 fs-6">{{ $displayStatus }}</span>
</div>
