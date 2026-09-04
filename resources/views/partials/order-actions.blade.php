@php use App\Enums\Order\OrderItemStatusEnum; @endphp
<div class="d-flex justify-content-start align-items-center">
    {{--        @if($editPermission)--}}
    <a
        class="btn btn-outline-blue me-2 p-1"
        data-id="{{$id}}"
        data-title="{{$title}}"
        title="{{$title}}"
        href="{{ $route }}"
    >
        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
             stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
             class="icon icon-tabler icons-tabler-outline icon-tabler-edit m-0">
            <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
            <path d="M7 7h-1a2 2 0 0 0 -2 2v9a2 2 0 0 0 2 2h9a2 2 0 0 0 2 -2v-1"/>
            <path d="M20.385 6.585a2.1 2.1 0 0 0 -2.97 -2.97l-8.415 8.385v3h3l8.385 -8.415z"/>
            <path d="M16 5l3 3"/>
        </svg>
        More Information
    </a>
    {{--    @endif--}}
    @if($panel === 'admin')
        <a
            class="btn btn-outline-blue me-2 p-1"
            data-id="{{$uuid}}"
            data-title="View Invoice"
            title="View Invoice"
            href="{{ url('admin/orders/invoice?id=' . $uuid) }}"
        >
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                 stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                 class="icon icon-tabler icons-tabler-outline icon-tabler-invoice me-0">
                <path stroke="none" d="M0 0h24v24H0z" fill="none"/>
                <path d="M14 3v4a1 1 0 0 0 1 1h4"/>
                <path
                    d="M19 12v7a1.78 1.78 0 0 1 -3.1 1.4a1.65 1.65 0 0 0 -2.6 0a1.65 1.65 0 0 1 -2.6 0a1.65 1.65 0 0 0 -2.6 0a1.78 1.78 0 0 1 -3.1 -1.4v-14a2 2 0 0 1 2 -2h7l5 5v4.25"/>
            </svg>
            Invoice
        </a>
    @endif
</div>
@if($editPermission)
    <div class="d-flex flex-wrap gap-1 me-2 mt-2">
        @if(empty($status) || $status === OrderItemStatusEnum::AWAITING_STORE_RESPONSE() || $status === OrderItemStatusEnum::PENDING())
            <button class="btn btn-sm btn-success me-1" data-bs-toggle="modal" data-bs-target="#acceptModel" data-id="{{$id}}">
                Accept
            </button>
            <button class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#rejectModel" data-id="{{$id}}">
                Reject
            </button>
        @elseif($status === OrderItemStatusEnum::ACCEPTED())
            <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#preparingModel" data-id="{{$id}}">
                Mark as Preparing
            </button>
        @elseif($status === OrderItemStatusEnum::PREPARING())
            <button class="btn btn-sm btn-info text-white btn-direct-status" data-id="{{$id}}" data-status="out_for_delivery">
                Out for Delivery
            </button>
        @elseif(in_array($status, [OrderItemStatusEnum::COLLECTED(), 'collected', 'out_for_delivery']))
            <button class="btn btn-sm btn-success btn-direct-status" data-id="{{$id}}" data-status="delivered">
                Mark Delivered
            </button>
        @endif
    </div>
@endif

<script>
    (function() {
        if (window.jQuery) {
            $(document).off('click', '.btn-direct-status').on('click', '.btn-direct-status', function(e) {
                e.preventDefault();
                const btn = $(this);
                const id = btn.data('id');
                const status = btn.data('status');

                console.group(`[OrderActions] Status Change Triggered: OrderItem ID #${id} -> ${status}`);
                console.log('Button:', btn);
                console.log('Target Status:', status);

                const csrfToken = '{{ csrf_token() }}';
                console.log('CSRF Token Found:', csrfToken ? 'YES' : 'NO (MISSING)');

                let title = 'Change Order Status?';
                let text = 'Are you sure you want to update this order status?';
                let confirmText = 'Yes, Update';
                let confirmColor = '#0054a6';
                let icon = 'question';

                if (status === 'out_for_delivery') {
                    title = 'Mark Out for Delivery?';
                    text = 'Are you sure you want to mark this order as Out for Delivery?';
                    confirmText = 'Yes, Out for Delivery';
                    confirmColor = '#02a8b5';
                    icon = 'info';
                } else if (status === 'delivered') {
                    title = 'Mark Order Delivered?';
                    text = 'Are you sure you want to mark this order as Delivered?';
                    confirmText = 'Yes, Mark Delivered';
                    confirmColor = '#2fb344';
                    icon = 'success';
                }

                const executeStatusChange = () => {
                    console.log('[OrderActions] Executing status change request...');
                    if (typeof Swal !== 'undefined') {
                        Swal.fire({
                            title: 'Updating Status...',
                            text: 'Please wait while order status is being updated.',
                            allowOutsideClick: false,
                            allowEscapeKey: false,
                            didOpen: () => {
                                Swal.showLoading();
                            }
                        });
                    }

                    const fetchUrl = `/seller/orders/${id}/${status}`;
                    console.log(`[OrderActions] Sending POST request to: ${fetchUrl}`);

                    $.ajax({
                        url: fetchUrl,
                        type: 'POST',
                        headers: {
                            'X-CSRF-TOKEN': csrfToken,
                            'Accept': 'application/json'
                        },
                        success: function(data) {
                            console.log('[OrderActions] AJAX Success response:', data);
                            if (data.success === false || data.status === false) {
                                const errorMsg = data.message || 'Could not update order status.';
                                console.error('[OrderActions] Update failed:', errorMsg);
                                if (typeof Swal !== 'undefined') {
                                    Swal.fire({
                                        icon: 'error',
                                        title: 'Update Failed',
                                        text: errorMsg
                                    });
                                } else {
                                    alert('Update Failed: ' + errorMsg);
                                }
                                console.groupEnd();
                                return;
                            }

                            const readable = status.replace(/_/g, ' ').toUpperCase();
                            console.log(`[OrderActions] Update successful! New Status: ${readable}`);
                            if (typeof Swal !== 'undefined') {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Status Updated!',
                                    text: data.message || `Order status successfully updated to ${readable}`,
                                    timer: 1600,
                                    showConfirmButton: false
                                });
                            }

                            setTimeout(function() {
                                console.log('[OrderActions] Reloading DataTables...');
                                if ($.fn.DataTable && $('#orders-table').length) {
                                    $('#orders-table').DataTable().ajax.reload(null, false);
                                } else {
                                    location.reload();
                                }
                                console.groupEnd();
                            }, 1600);
                        },
                        error: function(xhr, statusText, err) {
                            console.error('[OrderActions] AJAX Error:', xhr, statusText, err);
                            let errorMsg = 'An unexpected error occurred while updating status.';
                            if (xhr.responseJSON && xhr.responseJSON.message) {
                                errorMsg = xhr.responseJSON.message;
                            }
                            if (typeof Swal !== 'undefined') {
                                Swal.fire({
                                    icon: 'error',
                                    title: 'Error (' + xhr.status + ')',
                                    text: errorMsg
                                });
                            } else {
                                alert('Error (' + xhr.status + '): ' + errorMsg);
                            }
                            console.groupEnd();
                        }
                    });
                };

                if (typeof Swal !== 'undefined') {
                    Swal.fire({
                        title: title,
                        text: text,
                        icon: icon,
                        showCancelButton: true,
                        confirmButtonColor: confirmColor,
                        cancelButtonColor: '#6e7881',
                        confirmButtonText: confirmText,
                        cancelButtonText: 'Cancel'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            console.log('[OrderActions] User confirmed action.');
                            executeStatusChange();
                        } else {
                            console.log('[OrderActions] User cancelled action.');
                            console.groupEnd();
                        }
                    });
                } else {
                    if (confirm(text)) {
                        executeStatusChange();
                    } else {
                        console.groupEnd();
                    }
                }
            });
        }
    })();
</script>
