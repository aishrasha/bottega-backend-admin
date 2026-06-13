let map;
let polygon = null;
let originalPolygon = null;
let center = {lat: 40.749933, lng: -73.98633};
let otherZonePolygons = [];

let isDrawing = false;
let drawPoints = [];
let tempMarkers = [];
let tempPolyline = null;   // lines between points
let closingLine = null;    // line from last point back to first
let previewLine = null;    // mouse preview
let ignoreNextClick = false; // dblclick fires 2 clicks — block them

async function initMap() {
    await Promise.all([
        google.maps.importLibrary("maps"),
        google.maps.importLibrary("marker"),
    ]);

    const centerLatInput = document.getElementById('center-latitude');
    const centerLngInput = document.getElementById('center-longitude');
    if (centerLatInput.value && centerLngInput.value) {
        center = {lat: parseFloat(centerLatInput.value), lng: parseFloat(centerLngInput.value)};
    }

    map = new google.maps.Map(document.getElementById('map'), {
        center, zoom: 13, mapId: '4504f8b37365c3d0', mapTypeControl: false,
    });

    // Places API (optional)
    try {
        // await google.maps.importLibrary("places");
        const placeAutocomplete = new google.maps.places.PlaceAutocompleteElement();
        placeAutocomplete.id = 'place-autocomplete-input';
        const card = document.getElementById('place-autocomplete-card');
        card.appendChild(placeAutocomplete);
        card.style.display = 'block';
        map.controls[google.maps.ControlPosition.TOP_CENTER].push(card);
        const infoMarker = new google.maps.marker.AdvancedMarkerElement({map});
        const infoWindow = new google.maps.InfoWindow({});
        placeAutocomplete.addEventListener('gmp-select', async ({placePrediction}) => {
            const place = placePrediction.toPlace();
            await place.fetchFields({fields: ['displayName', 'formattedAddress', 'location']});
            place.viewport ? map.fitBounds(place.viewport) : (map.setCenter(place.location), map.setZoom(17));
            infoWindow.setContent(`<div><strong>${place.displayName}</strong><br>${place.formattedAddress}</div>`);
            infoWindow.setPosition(place.location);
            infoWindow.open({map, anchor: infoMarker, shouldFocus: false});
            infoMarker.position = place.location;
        });
    } catch (e) {
        console.warn('Places API not available:', e);
    }

    // Draw button
    const drawBtn = document.createElement('button');
    drawBtn.type = 'button';
    drawBtn.id = 'draw-polygon-btn';
    drawBtn.textContent = '✏️ Draw Zone';
    drawBtn.style.cssText = 'margin:10px;padding:8px 16px;background:#1a73e8;color:#fff;border:none;border-radius:4px;cursor:pointer;font-size:14px;font-weight:600;box-shadow:0 2px 6px rgba(0,0,0,.3)';
    map.controls[google.maps.ControlPosition.TOP_LEFT].push(drawBtn);
    drawBtn.addEventListener('click', () => isDrawing ? finishDrawing() : startDrawing());

    // Click — add point
    map.addListener('click', (e) => {
        if (!isDrawing) return;
        if (ignoreNextClick) { ignoreNextClick = false; return; }
        addDrawPoint(e.latLng);
    });

    // Mousemove — preview line + closing line to first point
    map.addListener('mousemove', (e) => {
        if (!isDrawing || drawPoints.length === 0) return;

        if (previewLine) previewLine.setMap(null);
        previewLine = new google.maps.Polyline({
            path: [drawPoints[drawPoints.length - 1], e.latLng],
            strokeColor: '#1a73e8', strokeOpacity: 0.7, strokeWeight: 2,
            strokeDashArray: '4 4', map
        });

        // Show closing line (last → first) when we have 2+ points
        if (closingLine) closingLine.setMap(null);
        if (drawPoints.length >= 2) {
            closingLine = new google.maps.Polyline({
                path: [e.latLng, drawPoints[0]],
                strokeColor: '#e53935', strokeOpacity: 0.5, strokeWeight: 1, map
            });
        }
    });

    map.addListener('rightclick', (e) => {
    if (!isDrawing) return;

    finishDrawing();
    });

    // Double-click — finish
    // map.addListener('dblclick', (e) => {
    //     if (!isDrawing) return;
    //     ignoreNextClick = true; // dblclick fires a click right after — skip it
    //     e.stop();
    //     finishDrawing();
    // });

    // Restore existing polygon on edit page
    const boundaryJsonInput = document.getElementById('boundary-json');
    if (boundaryJsonInput.value) {
        try {
            const pathArr = JSON.parse(boundaryJsonInput.value);
            if (Array.isArray(pathArr) && pathArr.length > 0) {
                const path = pathArr.map(c => new google.maps.LatLng(c.lat, c.lng));
                originalPolygon = createPolygon(path);
                map.fitBounds(getBoundsForPath(path));
                polygon = originalPolygon;
                updateHiddenInputs(polygon);
                setPolygonListeners(polygon);
            }
        } catch (e) {}
    }

    try { await renderOtherDeliveryZonesOnForm(); } catch (e) {}

    document.getElementById('clear-last')?.addEventListener('click', () => {
        clearPolygon();
        cancelDrawing();
    });

    document.getElementById('reset-zone')?.addEventListener('click', () => {
        if (!originalPolygon) return;
        if (polygon) polygon.setMap(null);
        const origPath = originalPolygon.getPath().getArray();
        polygon = createPolygon(origPath);
        map.fitBounds(getBoundsForPath(origPath));
        updateHiddenInputs(polygon);
        setPolygonListeners(polygon);
    });

    // Capture phase — runs BEFORE custom.js collects FormData
    document.querySelector('form.form-submit')?.addEventListener('submit', (e) => {
        if (polygon) updateHiddenInputs(polygon);
        const lat = document.getElementById('center-latitude').value;
        const lng = document.getElementById('center-longitude').value;
        const radius = document.getElementById('radius-km').value;
        if (!lat || !lng || !radius) {
            e.preventDefault();
            e.stopImmediatePropagation();
            alert('Please draw a delivery zone on the map before saving.');
        }
    }, true);
}

function startDrawing() {
    isDrawing = true;
    drawPoints = [];
    clearTempOverlays();
    if (polygon) { polygon.setMap(null); polygon = null; }
    document.getElementById('draw-polygon-btn').textContent = '✅ Right Click to Finish';
    document.getElementById('draw-polygon-btn').style.background = '#e53935';
    map.setOptions({draggableCursor: 'crosshair'});
}

function addDrawPoint(latLng) {
    drawPoints.push(latLng);

    // Small dot at each vertex
    const dot = new google.maps.Marker({
        position: latLng, map,
        icon: {path: google.maps.SymbolPath.CIRCLE, scale: 6, fillColor: '#fff', fillOpacity: 1, strokeWeight: 2, strokeColor: '#1a73e8'}
    });
    tempMarkers.push(dot);

    // Redraw polyline through all points
    if (tempPolyline) tempPolyline.setMap(null);
    tempPolyline = new google.maps.Polyline({
        path: drawPoints, strokeColor: '#1a73e8', strokeWeight: 2, map
    });
}

function finishDrawing() {
    if (drawPoints.length < 3) {
        alert('Please add at least 3 points to create a zone.');
        return;
    }

    const finalPoints = drawPoints.slice(); // snapshot before clearing
    clearTempOverlays();

    isDrawing = false;
    ignoreNextClick = false;
    document.getElementById('draw-polygon-btn').textContent = '✏️ Draw Zone';
    document.getElementById('draw-polygon-btn').style.background = '#1a73e8';
    map.setOptions({draggableCursor: null});

    if (polygon) polygon.setMap(null);
    polygon = createPolygon(finalPoints);
    updateHiddenInputs(polygon);
    setPolygonListeners(polygon);
}

function cancelDrawing() {
    isDrawing = false;
    ignoreNextClick = false;
    clearTempOverlays();
    const btn = document.getElementById('draw-polygon-btn');
    if (btn) { btn.textContent = '✏️ Draw Zone'; btn.style.background = '#1a73e8'; }
    map.setOptions({draggableCursor: null});
}

function clearTempOverlays() {
    tempMarkers.forEach(m => m.setMap(null));
    tempMarkers = [];
    if (tempPolyline) { tempPolyline.setMap(null); tempPolyline = null; }
    if (previewLine) { previewLine.setMap(null); previewLine = null; }
    if (closingLine) { closingLine.setMap(null); closingLine = null; }
    drawPoints = [];
}

function clearPolygon() {
    if (polygon) { polygon.setMap(null); polygon = null; }
    ['boundary-json', 'center-latitude', 'center-longitude', 'radius-km']
        .forEach(id => { document.getElementById(id).value = ''; });
}

function createPolygon(path) {
    return new google.maps.Polygon({
        paths: path,
        fillColor: '#FF0000', fillOpacity: 0.2,
        strokeColor: '#FF0000', strokeWeight: 2,
        clickable: true, editable: true, zIndex: 1, map
    });
}

function updateHiddenInputs(poly) {
    const path = poly.getPath().getArray().map(ll => ({lat: ll.lat(), lng: ll.lng()}));
    if (!path.length) return;

    const c = getPolygonCentroid(path);
    const r = getMaxRadiusKm(c, path);

    document.getElementById('boundary-json').value = JSON.stringify(path);
    document.getElementById('center-latitude').value = c.lat;
    document.getElementById('center-longitude').value = c.lng;
    document.getElementById('radius-km').value = r.toFixed(3);
}

function setPolygonListeners(poly) {
    ['set_at', 'insert_at', 'remove_at'].forEach(ev => {
        google.maps.event.clearListeners(poly.getPath(), ev);
        poly.getPath().addListener(ev, () => updateHiddenInputs(poly));
    });
}

function getPolygonCentroid(path) {
    let lat = 0, lng = 0;
    path.forEach(p => { lat += p.lat; lng += p.lng; });
    return {lat: lat / path.length, lng: lng / path.length};
}

function getMaxRadiusKm(c, path) {
    return path.reduce((max, p) => Math.max(max, haversineDistance(c, p)), 0);
}

function haversineDistance(c1, c2) {
    const R = 6371;
    const dLat = toRad(c2.lat - c1.lat), dLng = toRad(c2.lng - c1.lng);
    const a = Math.sin(dLat / 2) ** 2 + Math.sin(dLng / 2) ** 2 * Math.cos(toRad(c1.lat)) * Math.cos(toRad(c2.lat));
    return R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
}

function toRad(deg) { return deg * Math.PI / 180; }

function getBoundsForPath(path) {
    const bounds = new google.maps.LatLngBounds();
    path.forEach(ll => bounds.extend(ll));
    return bounds;
}

async function renderOtherDeliveryZonesOnForm() {
    if (otherZonePolygons.length) { otherZonePolygons.forEach(p => p.setMap(null)); otherZonePolygons = []; }
    const currentZoneId = parseInt(document.getElementById('current-zone-id')?.value) || null;
    const response = await fetch('/api/delivery-zone?per_page=500', {headers: {Accept: 'application/json'}});
    if (!response.ok) return;
    const json = await response.json();
    const items = json?.data?.data ?? json?.data ?? [];
    items.forEach(zone => {
        if (currentZoneId && zone.id === currentZoneId) return;
        if (!Array.isArray(zone.boundary_json) || zone.boundary_json.length < 3) return;
        const path = zone.boundary_json
            .map(pt => ({lat: parseFloat(pt.lat), lng: parseFloat(pt.lng)}))
            .filter(p => !isNaN(p.lat) && !isNaN(p.lng));
        if (path.length < 3) return;
        otherZonePolygons.push(new google.maps.Polygon({
            paths: path, strokeColor: '#0066ff', strokeOpacity: 0.8, strokeWeight: 2,
            fillColor: '#1a73e8', fillOpacity: 0.08, clickable: false, zIndex: 0, map
        }));
    });
}

try { initMap(); } catch (e) { console.error("Error initializing map:", e); }

document.addEventListener('DOMContentLoaded', function () {
    document.addEventListener('click', function (event) {
        handleDelete(event, '.delete-delivery-zone', `/${panel}/delivery-zones/`, 'You are about to delete this Zone.');
    });
});
