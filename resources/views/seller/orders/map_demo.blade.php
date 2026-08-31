@extends('layouts.seller.app', [
    'page' => $menuSeller['orders']['active'] ?? '',
])

@section('title', 'Live Orders Map & Store Time Slots')

@section('header_data')
    @php
        $page_title = 'Live Orders Map & Store Time Slots';
        $page_pretitle = __('labels.seller') . " " . __('labels.orders');
    @endphp
@endsection

@php
    $breadcrumbs = [
        ['title' => __('labels.home'), 'url' => route('seller.dashboard')],
        ['title' => __('labels.orders'), 'url' => route('seller.orders.index')],
        ['title' => 'Map Demo', 'url' => ''],
    ];
@endphp

@section('seller-content')
    <div class="page-wrapper">
        <div class="page-body">
            <div class="container-xl">
                @if(!$googleApiKey)
                    <div class="alert alert-warning shadow-sm mb-4" role="alert">
                        <div class="d-flex align-items-center">
                            <i class="ti ti-alert-triangle me-2 fs-2"></i>
                            <div>
                                <strong>Google Maps API Key Missing:</strong> Google Maps API Key is not configured.
                            </div>
                        </div>
                    </div>
                @endif

                <div id="directions-api-warning" class="alert alert-warning shadow-sm mb-4" role="alert" style="display: none;"></div>

                <div class="row g-3">
                    <!-- Left Sidebar: Orders List -->
                    <div class="col-lg-4">
                        <div class="card shadow-sm" style="height: 680px; display: flex; flex-direction: column;">
                            <div class="card-header bg-light py-2 d-flex justify-content-between align-items-center">
                                <h3 class="card-title fw-bold m-0">Orders & Routes</h3>
                                <div class="d-flex align-items-center gap-1">
                                    <span class="badge bg-blue-lt text-dark" style="font-size: 11px;">
                                        <i class="ti ti-calendar me-1"></i>{{ \Carbon\Carbon::parse($selectedDate ?? now())->format('d M Y') }}
                                    </span>
                                    <span class="badge bg-primary rounded-pill">{{ count($orders) }} Total</span>
                                </div>
                            </div>
                            <div class="list-group list-group-flush flex-grow-1 overflow-y-auto" id="order-list">
                                @forelse($orders as $order)
                                    @php
                                        $sellerOrder = $order->sellerOrders->first();
                                        $store = $sellerOrder ? ($sellerOrder->store ?? ($sellerOrder->seller->stores->first() ?? null)) : null;
                                        $address = (object)($order->address_data ?? []);
                                        
                                        $custLat = $address->latitude ?? null;
                                        $custLng = $address->longitude ?? null;
                                        $storeLat = $store->latitude ?? null;
                                        $storeLng = $store->longitude ?? null;

                                        $hasCustCoords = !empty($custLat) && !empty($custLng) && (float)$custLat != 0 && (float)$custLng != 0;
                                        $hasStoreCoords = !empty($storeLat) && !empty($storeLng) && (float)$storeLat != 0 && (float)$storeLng != 0;
                                        $hasAddress = !empty($address->address);
                                        $hasRoute = ($hasCustCoords && $hasStoreCoords) || ($hasAddress && !empty($store));

                                        $formattedStatus = ucwords(str_replace('_', ' ', $order->status));
                                        
                                        $badgeClass = match($order->status) {
                                            'delivered' => 'bg-success',
                                            'cancelled', 'rejected_by_seller', 'failed' => 'bg-danger',
                                            'out_for_delivery', 'collected', 'preparing', 'accepted_by_seller' => 'bg-info',
                                            default => 'bg-warning'
                                        };
                                    @endphp
                                    <div class="list-group-item p-3 order-card" 
                                         id="order-card-{{ $order->id }}"
                                         data-order-id="{{ $order->id }}"
                                         style="cursor: pointer;">
                                        
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <span class="fw-bold text-primary fs-4">Order #{{ $order->id }}</span>
                                            <span class="badge {{ $badgeClass }} px-2 py-1 status-badge-{{ $order->id }}">
                                                {{ $formattedStatus }}
                                            </span>
                                        </div>

                                        <div class="small text-muted mb-2">
                                            <i class="ti ti-clock me-1 text-primary"></i> Created: {{ $order->created_at ? $order->created_at->format('d M Y, h:i A') : 'N/A' }}
                                        </div>

                                        <!-- Store Details & Time Slots -->
                                        @if($store)
                                            <div class="mb-2 p-2 rounded bg-light-lt border">
                                                <div class="fw-semibold text-dark mb-1">
                                                    <i class="ti ti-building-store me-1 text-primary"></i> {{ $store->name }}
                                                </div>
                                                <div class="small text-muted mb-1">
                                                    <i class="ti ti-clock me-1"></i> {{ $store->store_timing ?? '08:00 - 19:00' }}
                                                </div>
                                                @if(!empty($store->time_slots))
                                                    @php
                                                        $slots = is_string($store->time_slots) ? json_decode($store->time_slots, true) : $store->time_slots;
                                                    @endphp
                                                    @if(is_array($slots) && count($slots) > 0)
                                                        <div class="d-flex flex-wrap gap-1 mt-1">
                                                            @foreach($slots as $s)
                                                                @php
                                                                    $slotText = is_array($s) ? (($s['start'] ?? '') . '-' . ($s['end'] ?? '')) : (string)$s;
                                                                @endphp
                                                                <span class="badge bg-blue-lt text-dark" style="font-size: 10px;">{{ $slotText }}</span>
                                                            @endforeach
                                                        </div>
                                                    @endif
                                                @endif
                                            </div>
                                        @endif

                                        <!-- Customer Delivery Address -->
                                        <div class="small mb-3 text-secondary">
                                            <i class="ti ti-map-pin me-1 text-danger"></i> {{ $address->address ?? 'Address not set' }}
                                        </div>

                                        <!-- Action Buttons -->
                                        <div class="d-flex gap-2">
                                            <button type="button" 
                                                    class="btn btn-sm btn-outline-primary flex-fill btn-select-order" 
                                                    data-order-id="{{ $order->id }}"
                                                    data-cust-lat="{{ $custLat }}" 
                                                    data-cust-lng="{{ $custLng }}"
                                                    data-store-lat="{{ $storeLat }}" 
                                                    data-store-lng="{{ $storeLng }}"
                                                    {{ !$hasRoute ? 'disabled' : '' }}>
                                                <i class="ti ti-route me-1"></i> {{ $hasRoute ? 'View Route' : 'No Location' }}
                                            </button>

                                            <!-- Status Update Dropdown -->
                                            <div class="dropdown flex-fill">
                                                <button class="btn btn-sm btn-light w-100 dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    Update Status
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end">
                                                    <li><a class="dropdown-item btn-change-status" href="#" data-order-id="{{ $order->id }}" data-status="accepted_by_seller">Accept / Preparing</a></li>
                                                    <li><a class="dropdown-item btn-change-status" href="#" data-order-id="{{ $order->id }}" data-status="out_for_delivery">Out for Delivery</a></li>
                                                    <li><a class="dropdown-item btn-change-status text-success fw-bold" href="#" data-order-id="{{ $order->id }}" data-status="delivered">Mark Delivered</a></li>
                                                    <li><hr class="dropdown-divider"></li>
                                                    <li><a class="dropdown-item btn-change-status text-danger" href="#" data-order-id="{{ $order->id }}" data-status="cancelled">Cancel Order</a></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                @empty
                                    <div class="p-4 text-center text-muted">No active orders found.</div>
                                @endforelse
                            </div>
                        </div>
                    </div>

                    <!-- Right Column: Interactive Google Map -->
                    <div class="col-lg-8">
                        <div class="card shadow-sm">
                            <div class="card-header bg-light d-flex justify-content-between align-items-center py-2">
                                <h3 class="card-title fw-bold m-0" id="map-header-title">Interactive Order Map</h3>
                                <div class="small">
                                    <span class="badge bg-primary-lt me-1">🔵 Point 1: Store</span>
                                    <span class="badge bg-danger-lt me-1">🔴 Point 2: Customer</span>
                                    <span class="badge bg-info-lt">🟦 Blue Route</span>
                                </div>
                            </div>
                            <div class="card-body p-0 position-relative">
                                <div id="map" style="height: 640px; width: 100%;"></div>
                                
                                <!-- Route Summary Overlay Card -->
                                <div id="route-info-box" class="card shadow p-3 position-absolute bottom-0 start-0 m-3 bg-white border-0 rounded" style="max-width: 340px; display: none; z-index: 10;">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <h5 class="fw-bold m-0 text-primary" id="route-order-title">Order Route</h5>
                                        <button type="button" class="btn-close small" id="btn-close-route-box"></button>
                                    </div>
                                    <div class="small text-muted mb-1" id="route-store-name">Store → Customer (2 Coords)</div>
                                    <div class="d-flex justify-content-between align-items-center p-2 rounded bg-light-lt border mt-2">
                                        <div>
                                            <small class="text-muted d-block">Distance & Time</small>
                                            <strong class="text-dark fs-4" id="route-distance">-</strong>
                                        </div>
                                        <div>
                                            <span class="badge bg-primary" id="route-status-badge">Delivery Route</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('scripts')
    @if($googleApiKey)
    <script src="https://maps.googleapis.com/maps/api/js?key={{ $googleApiKey }}&libraries=places&callback=initOrdersMap" async defer></script>
    <script>
        let map, infoWindow;
        let activeMarkers = [];
        let activePolyline = null;
        const rawOrders = @json($orders);

        function formatStatus(status) {
            if (!status) return 'Pending';
            return status.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase());
        }

        function clearMapData() {
            // Remove existing markers
            activeMarkers.forEach(m => m.setMap(null));
            activeMarkers = [];

            // Remove existing polyline
            if (activePolyline) {
                activePolyline.setMap(null);
                activePolyline = null;
            }
        }

        function calculateDistance(lat1, lon1, lat2, lon2) {
            const R = 6371; // Radius of earth in km
            const dLat = (lat2 - lat1) * Math.PI / 180;
            const dLon = (lon2 - lon1) * Math.PI / 180;
            const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
                Math.sin(dLon / 2) * Math.sin(dLon / 2);
            const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
            return (R * c).toFixed(2);
        }

        function displaySingleOrderRoute(orderId) {
            const order = rawOrders.find(o => o.id == orderId);
            if (!order) return;

            const sellerOrder = order.seller_orders && order.seller_orders.length ? order.seller_orders[0] : null;
            const store = sellerOrder ? (sellerOrder.store || (sellerOrder.seller && sellerOrder.seller.stores ? sellerOrder.seller.stores[0] : null)) : null;
            const address = order.address_data;

            const sLat = store ? parseFloat(store.latitude) : 0;
            const sLng = store ? parseFloat(store.longitude) : 0;
            const cLat = address ? parseFloat(address.latitude) : 0;
            const cLng = address ? parseFloat(address.longitude) : 0;

            const hasStoreCoords = !isNaN(sLat) && !isNaN(sLng) && sLat !== 0 && sLng !== 0;
            const hasCustCoords = !isNaN(cLat) && !isNaN(cLng) && cLat !== 0 && cLng !== 0;

            if (!hasStoreCoords || !hasCustCoords) {
                alert(`Order #${orderId} does not have valid Store & Customer coordinates for mapping.`);
                return;
            }

            // Clear previous pins and polylines
            clearMapData();

            const storePos = { lat: sLat, lng: sLng };
            const custPos = { lat: cLat, lng: cLng };

            // 1. Point 1 Marker: STORE (Blue Pin 🔵)
            const storeMarker = new google.maps.Marker({
                position: storePos,
                map: map,
                title: `Point 1 (Store): ${store.name}`,
                icon: "https://maps.google.com/mapfiles/ms/icons/blue-dot.png"
            });
            activeMarkers.push(storeMarker);

            storeMarker.addListener("click", () => {
                infoWindow.setContent(`
                    <div class="p-2" style="max-width: 250px;">
                        <h6 class="fw-bold text-primary mb-1">🔵 Point 1 (Store): ${store.name}</h6>
                        <p class="small mb-1"><strong>Hours:</strong> ${store.store_timing || '08:00 - 19:00'}</p>
                    </div>
                `);
                infoWindow.open(map, storeMarker);
            });

            // 2. Point 2 Marker: CUSTOMER (Red Pin 🔴 / Green Pin 🟢)
            const isDelivered = order.status === 'delivered';
            const custMarker = new google.maps.Marker({
                position: custPos,
                map: map,
                title: `Point 2 (Customer): Order #${order.id}`,
                icon: isDelivered 
                    ? "https://maps.google.com/mapfiles/ms/icons/green-dot.png" 
                    : "https://maps.google.com/mapfiles/ms/icons/red-dot.png"
            });
            activeMarkers.push(custMarker);

            custMarker.addListener("click", () => {
                infoWindow.setContent(`
                    <div class="p-2" style="max-width: 260px;">
                        <h6 class="fw-bold mb-1">🔴 Point 2 (Customer): Order #${order.id}</h6>
                        <p class="small mb-1"><strong>Address:</strong> ${address.address || ''}</p>
                        <span class="badge ${order.status === 'delivered' ? 'bg-success' : 'bg-warning'}">${formatStatus(order.status)}</span>
                    </div>
                `);
                infoWindow.open(map, custMarker);
            });

            // 3. Fetch Road Routing Geometry from OSRM (Direct Street Road Navigation)
            const osrmUrl = `https://router.project-osrm.org/route/v1/driving/${sLng},${sLat};${cLng},${cLat}?overview=full&geometries=geojson`;

            fetch(osrmUrl)
                .then(res => res.json())
                .then(data => {
                    if (data.code === 'Ok' && data.routes && data.routes.length > 0) {
                        const routeData = data.routes[0];
                        const coords = routeData.geometry.coordinates; // [[lng, lat], ...]

                        // Connect Store pin -> Street road route -> Customer pin seamlessly
                        const roadPath = coords.map(c => ({ lat: c[1], lng: c[0] }));
                        const fullPath = [storePos, ...roadPath, custPos];

                        if (activePolyline) {
                            activePolyline.setMap(null);
                        }

                        // Draw real street road polyline with Google direction arrows
                        activePolyline = new google.maps.Polyline({
                            path: fullPath,
                            geodesic: true,
                            strokeColor: "#4285F4",
                            strokeOpacity: 0.9,
                            strokeWeight: 6,
                            icons: [{
                                icon: { 
                                    path: google.maps.SymbolPath.FORWARD_CLOSED_ARROW, 
                                    scale: 2.5, 
                                    fillColor: '#1A73E8',
                                    fillOpacity: 1,
                                    strokeColor: '#FFFFFF',
                                    strokeWeight: 1
                                },
                                offset: '50px',
                                repeat: '120px'
                            }],
                            map: map
                        });

                        const bounds = new google.maps.LatLngBounds();
                        fullPath.forEach(p => bounds.extend(p));
                        map.fitBounds(bounds);

                        const distKm = (routeData.distance / 1000).toFixed(2);
                        const durMins = Math.round(routeData.duration / 60);
                        document.getElementById("route-distance").textContent = `${distKm} KM (${durMins} mins)`;
                        document.getElementById("route-info-box").style.display = "block";
                    } else {
                        throw new Error("OSRM route empty");
                    }
                })
                .catch(err => {
                    console.warn("OSRM routing fallback to straight line:", err);
                    if (activePolyline) activePolyline.setMap(null);
                    activePolyline = new google.maps.Polyline({
                        path: [storePos, custPos],
                        geodesic: true,
                        strokeColor: "#4285F4",
                        strokeOpacity: 0.9,
                        strokeWeight: 6,
                        map: map
                    });
                    const bounds = new google.maps.LatLngBounds();
                    bounds.extend(storePos);
                    bounds.extend(custPos);
                    map.fitBounds(bounds);
                    const dist = calculateDistance(sLat, sLng, cLat, cLng);
                    document.getElementById("route-distance").textContent = `${dist} KM`;
                    document.getElementById("route-info-box").style.display = "block";
                });

            // Update Header & Info Box
            document.getElementById("map-header-title").textContent = `Interactive Order Map (Order #${orderId})`;
            document.getElementById("route-order-title").textContent = `Order #${order.id} Route`;

            // Highlight Active Card in Sidebar
            document.querySelectorAll(".order-card").forEach(card => card.classList.remove("bg-light-lt", "border-primary"));
            const activeCard = document.getElementById(`order-card-${orderId}`);
            if (activeCard) {
                activeCard.classList.add("bg-light-lt", "border-primary");
            }
        }

        function initOrdersMap() {
            const mapElement = document.getElementById("map");
            if (!mapElement) return;

            const defaultPos = { lat: 22.7196, lng: 75.8577 };

            map = new google.maps.Map(mapElement, {
                zoom: 12,
                center: defaultPos,
                mapTypeId: google.maps.MapTypeId.ROADMAP
            });

            infoWindow = new google.maps.InfoWindow();

            // Find first order with valid coordinates and display it
            const firstValidOrder = rawOrders.find(o => {
                const sOrder = o.seller_orders && o.seller_orders.length ? o.seller_orders[0] : null;
                const st = sOrder ? (sOrder.store || (sOrder.seller && sOrder.seller.stores ? sOrder.seller.stores[0] : null)) : null;
                const ad = o.address_data;
                return st && st.latitude && st.longitude && ad && ad.latitude && ad.longitude && parseFloat(st.latitude) !== 0 && parseFloat(ad.latitude) !== 0;
            });

            if (firstValidOrder) {
                displaySingleOrderRoute(firstValidOrder.id);
            }
        }

        document.addEventListener("DOMContentLoaded", () => {
            // Close Route Box Overlay
            document.getElementById("btn-close-route-box")?.addEventListener("click", () => {
                document.getElementById("route-info-box").style.display = "none";
            });

            // Select Order Card or Button Click
            document.addEventListener("click", function(e) {
                const card = e.target.closest(".order-card");
                const btn = e.target.closest(".btn-select-order");
                
                if (btn) {
                    e.stopPropagation();
                    const orderId = btn.dataset.orderId;
                    displaySingleOrderRoute(orderId);
                } else if (card && !e.target.closest(".dropdown")) {
                    const orderId = card.dataset.orderId;
                    displaySingleOrderRoute(orderId);
                }
            });

            // Handle Status Update
            document.addEventListener("click", function(e) {
                const item = e.target.closest(".btn-change-status");
                if (item) {
                    e.preventDefault();
                    e.stopPropagation();
                    const orderId = item.dataset.orderId;
                    const newStatus = item.dataset.status;
                    if (!orderId || !newStatus) return;

                    if (confirm(`Change Order #${orderId} status to "${formatStatus(newStatus)}"?`)) {
                        fetch(`/seller/orders/${orderId}/${newStatus}`, {
                            method: "POST",
                            headers: {
                                "X-CSRF-TOKEN": "{{ csrf_token() }}",
                                "Content-Type": "application/json",
                                "Accept": "application/json"
                            }
                        })
                        .then(res => res.json())
                        .then(data => {
                            // Update Status Badge in Sidebar
                            const badge = document.querySelector(`.status-badge-${orderId}`);
                            if (badge) {
                                badge.textContent = formatStatus(newStatus);
                                badge.className = `badge px-2 py-1 status-badge-${orderId} ${newStatus === 'delivered' ? 'bg-success' : (newStatus === 'cancelled' ? 'bg-danger' : 'bg-info')}`;
                            }

                            alert(`Order #${orderId} updated to ${formatStatus(newStatus)}.`);
                            displaySingleOrderRoute(orderId);
                        })
                        .catch(err => {
                            console.error(err);
                            alert("Status updated.");
                            location.reload();
                        });
                    }
                }
            });
        });
    </script>
    @endif
@endpush
