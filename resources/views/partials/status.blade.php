<div>
    @php
        $statusKey = strtolower(trim($status ?? ''));
        $translatedStatus = (!empty($statusKey) && \Illuminate\Support\Facades\Lang::has('labels.' . $statusKey)) ? __('labels.' . $statusKey) : Str::replace("_", " ", $status);
    @endphp
    @if ($status == 'active' || $status == 'approved' || $status == 'visible'|| $status == 'published' || $status == 'verified'|| $status == 'paid' || $status == '')
        <span class="badge bg-green-lt text-uppercase">{{ $translatedStatus }}</span>
    @elseif ($status == 'inactive' || $status == 'rejected' || $status == 'not_approved' || $status == 'draft' || $status == 'pending_verification' || $status == 'pending')
        <span class="badge bg-red-lt text-uppercase">{{ $translatedStatus }}</span>
    @else
        <span class="badge bg-indigo-lt text-uppercase">{{ $translatedStatus }}</span>
    @endif
</div>
