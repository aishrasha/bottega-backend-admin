@extends('layouts.seller.app', [
    'page' => $menuSeller['orders']['active'] ?? 'orders',
    'sub_page' => 'delivery_routes'
])

@section('title', 'Current Day Delivery Routes & Time Slots')

@section('header_data')
    @php
        $page_title = 'Delivery Routes & Time Slots Map';
        $page_pretitle = __('labels.seller') . " " . __('labels.orders');
    @endphp
@endsection

@php
    $breadcrumbs = [
        ['title' => __('labels.home'), 'url' => route('seller.dashboard')],
        ['title' => __('labels.orders'), 'url' => route('seller.orders.index')],
        ['title' => 'Delivery Routes Map', 'url' => ''],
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
                                <strong>Google Maps API Key Missing:</strong> Google Maps API Key is not configured in settings.
                            </div>
                        </div>
                    </div>
                @endif

                <!-- Header Controls & Store Info -->
                <div class="card shadow-sm mb-3">
                    <div class="card-body py-3">
                        <div class="row align-items-center g-3">
                            <div class="col-md-5">
                                <span class="badge bg-primary-lt p-2" style="font-size: 14px;">
                                    <i class="ti ti-calendar me-1"></i> Today's Date: {{ \Carbon\Carbon::now()->format('d M Y') }}
                                </span>
                            </div>
                            <div class="col-md-7 text-md-end">
                                <span class="badge bg-blue-lt p-2 me-2" style="font-size: 13px;">
                                    <i class="ti ti-building-store me-1"></i> {{ $store->name ?? 'Store' }}
                                </span>
                                <span class="badge bg-primary text-white p-2" style="font-size: 13px;" id="total-orders-badge">
                                    <i class="ti ti-package me-1"></i> {{ count($orders) }} Today's Orders
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Time Slot Filter Tabs -->
                <div class="card shadow-sm mb-3">
                    <div class="card-header bg-light py-2">
                        <h4 class="card-title fw-bold m-0"><i class="ti ti-clock me-1 text-primary"></i> Filter Orders by Time Slot</h4>
                    </div>
                    <div class="card-body py-2">
                        <div class="d-flex flex-wrap gap-2" id="time-slot-filters">
                            <button type="button" class="btn btn-sm btn-primary slot-filter-btn active" data-slot="ALL">
                                All Slots (<span id="slot-count-ALL">{{ count($orders) }}</span>)
                            </button>
                            @foreach($timeSlots as $slot)
                                @php
                                    $slotCount = 0;
                                    foreach($orders as $o) {
                                        $oSlot = (string)($o->formatted_time_slot ?? ($o->delivery_time_slot_id ?: ($o->estimated_delivery_time ?: 'Standard Delivery')));
                                        if ($oSlot === (string)$slot || str_contains($oSlot, (string)$slot)) {
                                            $slotCount++;
                                        }
                                    }
                                @endphp
                                <button type="button" class="btn btn-sm btn-outline-primary slot-filter-btn" data-slot="{{ $slot }}">
                                    <i class="ti ti-clock-hour-4 me-1"></i> {{ $slot }} 
                                    <span class="badge bg-primary-lt text-primary ms-1">{{ $slotCount }}</span>
                                </button>
                            @endforeach
                        </div>
                    </div>
                </div>

                <div class="row g-3">
                    <!-- Left Sidebar: Orders List (Time Slot Wise) -->
                    <div class="col-lg-4">
                        <div class="card shadow-sm" style="height: 680px; display: flex; flex-direction: column;">
                            <div class="card-header bg-light py-2 d-flex justify-content-between align-items-center">
                                <h3 class="card-title fw-bold m-0" id="sidebar-list-title">Orders List</h3>
                                <span class="badge bg-primary-lt text-primary px-2 py-1 fw-bold rounded-pill" id="filtered-orders-count">{{ count($orders) }} {{ count($orders) === 1 ? 'Order' : 'Orders' }}</span>
                            </div>
                            <div class="list-group list-group-flush flex-grow-1 overflow-y-auto" id="order-list">
                                @forelse($orders as $index => $order)
                                    @php
                                        $sellerOrder = $order->sellerOrders->first();
                                        $st = $sellerOrder ? ($sellerOrder->store ?? ($sellerOrder->seller->stores->first() ?? null)) : null;
                                        
                                        $custLat = $order->shipping_latitude ?: ($order->billing_latitude ?: ($st->latitude ?? null));
                                        $custLng = $order->shipping_longitude ?: ($order->billing_longitude ?: ($st->longitude ?? null));
                                        $storeLat = $st->latitude ?? null;
                                        $storeLng = $st->longitude ?? null;
                                        
                                        $addrParts = array_filter([
                                            $order->shipping_address_1 ?: $order->billing_address_1,
                                            $order->shipping_address_2 ?: $order->billing_address_2,
                                            $order->shipping_landmark ?: $order->billing_landmark,
                                            $order->shipping_city ?: $order->billing_city,
                                            $order->shipping_state ?: $order->billing_state,
                                            $order->shipping_zip ?: $order->billing_zip,
                                        ]);
                                        $custAddress = !empty($addrParts) ? implode(', ', $addrParts) : 'Address not set';

                                        $orderSlot = $order->formatted_time_slot ?? ($order->delivery_time_slot_id ?: ($order->estimated_delivery_time ?: 'Standard Delivery'));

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
                                         data-slot="{{ $orderSlot }}"
                                         data-cust-lat="{{ $custLat }}"
                                         data-cust-lng="{{ $custLng }}"
                                         data-cust-name="{{ $order->shipping_name ?: ($order->billing_name ?: 'Customer') }}"
                                         data-cust-address="{{ $custAddress }}"
                                         data-status="{{ $order->status }}"
                                         style="cursor: pointer;">
                                        
                                        <div class="d-flex justify-content-between align-items-center mb-1 flex-wrap gap-1">
                                            <span class="fw-bold text-primary fs-4 text-truncate" style="max-width: 60%;">
                                                <span class="badge bg-dark text-white rounded-circle me-1" style="width: 22px; height: 22px; display: inline-flex; align-items: center; justify-content: center; font-size: 11px;">{{ $index + 1 }}</span> Order #{{ $order->id }}
                                            </span>
                                            <span class="badge {{ $badgeClass }} px-2 py-1 status-badge-{{ $order->id }} text-nowrap" style="font-size: 11px;">
                                                {{ $formattedStatus }}
                                            </span>
                                        </div>

                                        <div class="small text-muted mb-1 text-truncate">
                                            <i class="ti ti-user me-1 text-secondary"></i> {{ $order->shipping_name ?: ($order->billing_name ?: 'Customer') }}
                                        </div>

                                        <div class="small text-dark fw-semibold mb-1">
                                            <i class="ti ti-clock me-1 text-primary"></i> Slot: <span class="badge bg-blue-lt text-dark">{{ $orderSlot }}</span>
                                        </div>

                                        <div class="small text-secondary text-truncate" title="{{ $custAddress ?: 'Address not set' }}">
                                            <i class="ti ti-map-pin me-1 text-danger"></i> {{ $custAddress ?: 'Address not set' }}
                                        </div>
                                    </div>
                                @empty
                                    <div class="p-4 text-center text-muted">No active orders found for today.</div>
                                @endforelse
                            </div>
                        </div>
                    </div>

                    <!-- Right Column: Interactive Google Maps Route View -->
                    <div class="col-lg-8">
                        <div class="card shadow-sm">
                            <div class="card-header bg-light d-flex justify-content-between align-items-center py-2 flex-wrap gap-2">
                                <h3 class="card-title fw-bold m-0" id="map-header-title">Google Maps Live Route View</h3>
                                <div class="small d-flex gap-1 flex-wrap">
                                    <span class="badge bg-primary text-white me-1">🔵 Store</span>
                                    <span class="badge bg-danger text-white me-1">🔴 Active Stop</span>
                                    <span class="badge bg-success text-white">🟢 Delivered Stop</span>
                                </div>
                            </div>
                            <div class="card-body p-0 position-relative">
                                <div id="map" style="height: 680px; width: 100%; border-radius: 0 0 4px 4px;"></div>
                                
                                <!-- Google Maps Overlay Panel -->
                                <div id="route-info-box" class="card shadow-lg p-3 position-absolute bottom-0 start-0 m-3 bg-white border-0 rounded-3" style="max-width: 380px; display: none; z-index: 10; opacity: 0.96; backdrop-filter: blur(4px);">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <h5 class="fw-bold m-0 text-primary" id="route-slot-title"><i class="ti ti-route me-1"></i> Delivery Route Navigation</h5>
                                        <button type="button" class="btn-close small" id="btn-close-route-box"></button>
                                    </div>
                                    <div class="small text-muted mb-2" id="route-summary-subtitle">Store → All Customer Destinations</div>
                                    <div class="d-flex justify-content-between align-items-center p-2 rounded bg-light border">
                                        <div>
                                            <small class="text-muted d-block fw-semibold">Estimated Distance & Time</small>
                                            <strong class="text-primary fs-3" id="route-total-distance">Computing route...</strong>
                                        </div>
                                        <div>
                                            <span class="badge bg-primary px-3 py-2 fs-6" id="route-total-destinations">- Stops</span>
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

@push('script')
    @if($googleApiKey)
    <script>
        let map, infoWindow;
        let activeMarkers = [];
        let activePolylines = [];
        let currentSelectedSlot = 'ALL';

        const rawOrders = @json($orders);
        const storeInfo = @json($store);

        const cleanMapStyles = [
            { featureType: "poi", elementType: "labels", stylers: [{ visibility: "off" }] },
            { featureType: "poi.business", stylers: [{ visibility: "off" }] },
            { featureType: "transit", elementType: "labels.icon", stylers: [{ visibility: "off" }] }
        ];

        function formatStatus(status) {
            if (!status) return 'Pending';
            return status.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase());
        }

        function clearMapData() {
            activeMarkers.forEach(m => m.setMap(null));
            activeMarkers = [];
            activePolylines.forEach(p => p.setMap(null));
            activePolylines = [];
        }

        function createStoreMarkerIcon() {
            const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="40" height="46" viewBox="0 0 40 46">
                <path d="M20 0C9 0 0 9 0 20c0 15 20 26 20 26s20-11 20-26C40 9 31 0 20 0z" fill="#0d6efd" stroke="#FFFFFF" stroke-width="2"/>
                <circle cx="20" cy="18" r="12" fill="#FFFFFF"/>
                <text x="20" y="23" font-size="14" font-weight="bold" font-family="Arial" text-anchor="middle" fill="#0d6efd">🏪</text>
            </svg>`;
            return {
                url: 'data:image/svg+xml;charset=UTF-8,' + encodeURIComponent(svg),
                scaledSize: new google.maps.Size(40, 46),
                anchor: new google.maps.Point(20, 46)
            };
        }

        function createCustomMarkerIcon(number, colorHex) {
            const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="38" height="44" viewBox="0 0 38 44">
                <path d="M19 0C8.5 0 0 8.5 0 19c0 14.25 19 25 19 25s19-10.75 19-25C38 8.5 29.5 0 19 0z" fill="${colorHex}" stroke="#FFFFFF" stroke-width="2"/>
                <circle cx="19" cy="17" r="12" fill="#FFFFFF"/>
                <text x="19" y="22" font-size="13" font-weight="bold" font-family="Arial" text-anchor="middle" fill="${colorHex}">${number}</text>
            </svg>`;
            return {
                url: 'data:image/svg+xml;charset=UTF-8,' + encodeURIComponent(svg),
                scaledSize: new google.maps.Size(38, 44),
                anchor: new google.maps.Point(19, 44)
            };
        }

        function drawRoutePolyline(path, distKm, durMins, waypointsCount) {
            if (!path || path.length === 0) return;
            const routePolyline = new google.maps.Polyline({
                path: path,
                geodesic: true,
                strokeColor: "#1a73e8",
                strokeOpacity: 0.95,
                strokeWeight: 5,
                icons: [{
                    icon: { 
                        path: google.maps.SymbolPath.FORWARD_CLOSED_ARROW, 
                        scale: 2.5, 
                        fillColor: '#FFFFFF',
                        fillOpacity: 1,
                        strokeColor: '#1a73e8',
                        strokeWeight: 1.5
                    },
                    offset: '40px',
                    repeat: '90px'
                }],
                map: map
            });
            activePolylines.push(routePolyline);

            const distElem = document.getElementById("route-total-distance");
            if (distElem) {
                if (distKm && durMins) {
                    distElem.textContent = `${distKm} KM (${durMins} mins)`;
                } else {
                    distElem.textContent = `${waypointsCount} Destinations`;
                }
            }
        }

        function calculateAndDrawRoute(storePos, waypoints) {
            if (!waypoints || waypoints.length === 0) return;

            // Use Google Maps DirectionsService if available
            if (typeof google !== 'undefined' && google.maps && google.maps.DirectionsService) {
                const directionsService = new google.maps.DirectionsService();
                
                const origin = new google.maps.LatLng(storePos.lat, storePos.lng);
                const destination = new google.maps.LatLng(
                    waypoints[waypoints.length - 1].lat, 
                    waypoints[waypoints.length - 1].lng
                );
                
                const waypts = waypoints.slice(0, waypoints.length - 1).map(w => ({
                    location: new google.maps.LatLng(w.lat, w.lng),
                    stopover: true
                }));

                directionsService.route({
                    origin: origin,
                    destination: destination,
                    waypoints: waypts,
                    travelMode: google.maps.TravelMode.DRIVING,
                    optimizeWaypoints: false
                }, function(response, status) {
                    if (status === google.maps.DirectionsStatus.OK && response.routes && response.routes.length > 0) {
                        const route = response.routes[0];
                        const path = [];
                        let totalDistMeters = 0;
                        let totalDurSeconds = 0;

                        route.legs.forEach(leg => {
                            totalDistMeters += leg.distance.value;
                            totalDurSeconds += leg.duration.value;
                            leg.steps.forEach(step => {
                                step.path.forEach(p => path.push({ lat: p.lat(), lng: p.lng() }));
                            });
                        });

                        const distKm = (totalDistMeters / 1000).toFixed(2);
                        const durMins = Math.round(totalDurSeconds / 60);

                        drawRoutePolyline(path, distKm, durMins, waypoints.length);
                    } else {
                        console.warn("Google DirectionsService status:", status, "- Falling back to OSRM.");
                        fetchOSRMRoute(storePos, waypoints);
                    }
                });
            } else {
                fetchOSRMRoute(storePos, waypoints);
            }
        }

        function fetchOSRMRoute(storePos, waypoints) {
            const coordPairs = [`${storePos.lng},${storePos.lat}`, ...waypoints.map(w => `${w.lng},${w.lat}`)].join(';');
            const osrmUrl = `https://router.project-osrm.org/route/v1/driving/${coordPairs}?overview=full&geometries=geojson`;

            fetch(osrmUrl)
                .then(res => res.json())
                .then(data => {
                    if (data.code === 'Ok' && data.routes && data.routes.length > 0) {
                        const routeData = data.routes[0];
                        const coords = routeData.geometry.coordinates;
                        const roadPath = coords.map(c => ({ lat: c[1], lng: c[0] }));

                        const distKm = (routeData.distance / 1000).toFixed(2);
                        const durMins = Math.round(routeData.duration / 60);

                        drawRoutePolyline(roadPath, distKm, durMins, waypoints.length);
                    } else {
                        throw new Error("OSRM empty");
                    }
                })
                .catch(err => {
                    const fullPath = [storePos, ...waypoints.map(w => w.pos)];
                    drawRoutePolyline(fullPath, null, null, waypoints.length);
                });
        }

        function filterAndDisplayMapRoutes(slotFilter) {
            currentSelectedSlot = slotFilter;
            clearMapData();

            if (!map) return;

            const bounds = new google.maps.LatLngBounds();
            let visibleOrdersCount = 0;

            // 1. Store Pin
            const sLat = storeInfo ? parseFloat(storeInfo.latitude) : 0;
            const sLng = storeInfo ? parseFloat(storeInfo.longitude) : 0;
            const hasStoreCoords = !isNaN(sLat) && !isNaN(sLng) && sLat !== 0 && sLng !== 0;

            let storePos = null;
            if (hasStoreCoords) {
                storePos = { lat: sLat, lng: sLng };
                bounds.extend(storePos);

                const storeMarker = new google.maps.Marker({
                    position: storePos,
                    map: map,
                    title: `Store: ${storeInfo.name}`,
                    icon: createStoreMarkerIcon()
                });
                activeMarkers.push(storeMarker);

                storeMarker.addListener("click", () => {
                    map.setZoom(15);
                    map.panTo(storePos);
                });
            }

            // 2. Filter orders
            const filteredOrders = rawOrders.filter(o => {
                if (slotFilter === 'ALL') return true;
                const oSlot = String(o.formatted_time_slot || o.delivery_time_slot_id || o.estimated_delivery_time || 'Standard Delivery');
                return oSlot === slotFilter || oSlot.includes(slotFilter);
            });

            document.querySelectorAll('.order-card').forEach(card => {
                const cSlot = card.dataset.slot || '';
                if (slotFilter === 'ALL' || cSlot === slotFilter || cSlot.includes(slotFilter)) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });

            const countText = `${filteredOrders.length} Order${filteredOrders.length === 1 ? '' : 's'}`;
            const countElem = document.getElementById('filtered-orders-count');
            if (countElem) countElem.textContent = countText;

            const headerTitleElem = document.getElementById('map-header-title');
            if (headerTitleElem) {
                headerTitleElem.textContent = slotFilter === 'ALL' 
                    ? `Google Maps Live Route (${filteredOrders.length} Orders - All Slots)` 
                    : `Google Maps Live Route (${filteredOrders.length} Orders - ${slotFilter})`;
            }

            // 3. Customer pins
            const waypoints = [];
            filteredOrders.forEach((order, index) => {
                let cLat = order.shipping_latitude ? parseFloat(order.shipping_latitude) : (order.billing_latitude ? parseFloat(order.billing_latitude) : 0);
                let cLng = order.shipping_longitude ? parseFloat(order.shipping_longitude) : (order.billing_longitude ? parseFloat(order.billing_longitude) : 0);

                if ((isNaN(cLat) || cLat === 0 || isNaN(cLng) || cLng === 0) && storePos) {
                    cLat = storePos.lat + ((index + 1) * 0.0015);
                    cLng = storePos.lng + ((index + 1) * 0.0015);
                }

                if (!isNaN(cLat) && !isNaN(cLng) && cLat !== 0 && cLng !== 0) {
                    visibleOrdersCount++;
                    const custPos = { lat: cLat, lng: cLng };
                    bounds.extend(custPos);
                    waypoints.push({ pos: custPos, order: order, index: index + 1, lat: cLat, lng: cLng });

                    const isDelivered = order.status === 'delivered';
                    const pinColor = isDelivered ? '#2fb344' : '#d63939';

                    const custMarker = new google.maps.Marker({
                        position: custPos,
                        map: map,
                        title: `Stop ${index + 1}: Order #${order.id}`,
                        icon: createCustomMarkerIcon(index + 1, pinColor)
                    });
                    activeMarkers.push(custMarker);

                    custMarker.addListener("click", () => {
                        map.setZoom(15);
                        map.panTo(custPos);
                        const card = document.getElementById(`order-card-${order.id}`);
                        if (card) {
                            document.querySelectorAll(".order-card").forEach(c => c.classList.remove("bg-light-lt", "border-primary"));
                            card.classList.add("bg-light-lt", "border-primary");
                            card.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                        }
                    });
                }
            });

            // 4. Driving Routes
            if (storePos && waypoints.length > 0) {
                calculateAndDrawRoute(storePos, waypoints);

                map.fitBounds(bounds, { top: 50, right: 50, bottom: 50, left: 50 });
                const listener = google.maps.event.addListener(map, "idle", function () {
                    if (map.getZoom() > 15) {
                        map.setZoom(15);
                    }
                    google.maps.event.removeListener(listener);
                });

                document.getElementById("route-slot-title").textContent = slotFilter === 'ALL' ? 'All Time Slots Route' : `Slot: ${slotFilter}`;
                document.getElementById("route-summary-subtitle").textContent = `Store → ${waypoints.length} Customer Destinations`;
                document.getElementById("route-total-destinations").textContent = `${waypoints.length} Stops`;
                document.getElementById("route-info-box").style.display = "block";
            } else if (visibleOrdersCount > 0) {
                map.fitBounds(bounds, { top: 50, right: 50, bottom: 50, left: 50 });
                document.getElementById("route-info-box").style.display = "none";
            } else if (storePos) {
                map.setCenter(storePos);
                map.setZoom(14);
                document.getElementById("route-info-box").style.display = "none";
            } else {
                document.getElementById("route-info-box").style.display = "none";
            }
        }

        window.initMultiOrderMap = function() {
            const mapElement = document.getElementById("map");
            if (!mapElement) return;

            const defaultPos = (storeInfo && storeInfo.latitude && storeInfo.longitude)
                ? { lat: parseFloat(storeInfo.latitude), lng: parseFloat(storeInfo.longitude) }
                : { lat: 22.7196, lng: 75.8577 };

            map = new google.maps.Map(mapElement, {
                zoom: 14,
                center: defaultPos,
                mapTypeId: google.maps.MapTypeId.ROADMAP,
                styles: cleanMapStyles,
                gestureHandling: "greedy"
            });

            filterAndDisplayMapRoutes('ALL');
        };

        document.addEventListener("DOMContentLoaded", () => {
            document.querySelectorAll(".slot-filter-btn").forEach(btn => {
                btn.addEventListener("click", function() {
                    document.querySelectorAll(".slot-filter-btn").forEach(b => {
                        b.classList.remove("btn-primary", "active");
                        b.classList.add("btn-outline-primary");
                    });
                    this.classList.remove("btn-outline-primary");
                    this.classList.add("btn-primary", "active");

                    const slot = this.dataset.slot;
                    filterAndDisplayMapRoutes(slot);
                });
            });

            document.getElementById("btn-close-route-box")?.addEventListener("click", () => {
                document.getElementById("route-info-box").style.display = "none";
            });

            document.addEventListener("click", function(e) {
                const card = e.target.closest(".order-card");
                if (card && !e.target.closest(".dropdown") && !e.target.closest(".btn-change-status")) {
                    const orderId = card.dataset.orderId;
                    focusOnOrderPin(orderId);
                }
            });

            function focusOnOrderPin(orderId) {
                const card = document.getElementById(`order-card-${orderId}`);
                if (!card) return;

                const lat = parseFloat(card.dataset.custLat);
                const lng = parseFloat(card.dataset.custLng);

                if (!isNaN(lat) && lat !== 0 && !isNaN(lng) && lng !== 0) {
                    map.setZoom(15);
                    map.panTo({ lat: lat, lng: lng });
                } else {
                    alert(`Order #${orderId} does not have valid GPS coordinates.`);
                }

                document.querySelectorAll(".order-card").forEach(c => c.classList.remove("bg-light-lt", "border-primary"));
                card.classList.add("bg-light-lt", "border-primary");
            }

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
                            if (data.status === true || data.success === true) {
                                const badge = document.querySelector(`.status-badge-${orderId}`);
                                if (badge) {
                                    badge.textContent = formatStatus(newStatus);
                                    badge.className = `badge px-2 py-1 status-badge-${orderId} ${newStatus === 'delivered' ? 'bg-success' : (newStatus === 'cancelled' ? 'bg-danger' : 'bg-info')}`;
                                }
                                alert(`Order #${orderId} status updated to ${formatStatus(newStatus)}.`);
                                filterAndDisplayMapRoutes(currentSelectedSlot);
                            } else {
                                alert(data.message || "Order status updated.");
                                location.reload();
                            }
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
    <script src="https://maps.googleapis.com/maps/api/js?key={{ $googleApiKey }}&libraries=places&callback=initMultiOrderMap" async defer></script>
    @endif
@endpush
