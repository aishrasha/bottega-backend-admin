<?php

namespace App\Http\Controllers\Api;

use App\Enums\ActiveInactiveStatusEnum;
use App\Http\Controllers\Controller;
use App\Http\Requests\DeliveryZone\StoreDeliveryZoneRequest;
use App\Http\Requests\DeliveryZone\UpdateDeliveryZoneRequest;
use App\Http\Resources\DeliveryZoneResource;
use App\Models\DeliveryZone;
use App\Services\DeliveryZoneService;
use App\Types\Api\ApiResponseType;
use Dedoc\Scramble\Attributes\Group;
use Dedoc\Scramble\Attributes\QueryParameter;
use Illuminate\Database\Eloquent\ModelNotFoundException;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

#[Group('Delivery Zones')]
class DeliveryZoneApiController extends Controller
{
    /**
     * Get all delivery zones with pagination and search.
     *
     * @param Request $request
     * @return JsonResponse
     */
    #[QueryParameter('page', description: 'Page number for pagination.', type: 'int', default: 1, example: 1)]
    #[QueryParameter('per_page', description: 'Number of items per page.', type: 'int', default: 15, example: 15)]
    #[QueryParameter('search', description: 'Search term to filter delivery zones by name.', type: 'string', example: 'downtown')]
    public function index(Request $request): JsonResponse
    {
        $perPage = $request->input('per_page', 15);
        $searchTerm = $request->input('search');

        $query = DeliveryZone::query();
        $query->where('status', ActiveInactiveStatusEnum::ACTIVE());
        $query->where('created_by', auth()->id());
        // Add search functionality
        if ($searchTerm) {
            $query->where(function ($q) use ($searchTerm) {
                $q->where('name', 'LIKE', '%' . $searchTerm . '%')
                  ->orWhere('slug', 'LIKE', '%' . $searchTerm . '%');
            });
        }

        $zones = $query->orderBy('name')->paginate($perPage);

        $response = [
            'current_page' => $zones->currentPage(),
            'last_page' => $zones->lastPage(),
            'per_page' => $zones->perPage(),
            'total' => $zones->total(),
            'data' => DeliveryZoneResource::collection($zones->items()),
        ];

        return ApiResponseType::sendJsonResponse(
            success: true,
            message: __('messages.delivery_zones_found'),
            data: $response
        );
    }

    /**
     * Get a specific delivery zone by ID.
     *
     * @param int $id
     * @return JsonResponse
     */
    public function show(int $id): JsonResponse
    {
        $zone = DeliveryZone::where('status', ActiveInactiveStatusEnum::ACTIVE())->find($id);

        if (!$zone) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.delivery_zone_not_found'),
                data: []
            );
        }

        return ApiResponseType::sendJsonResponse(
            success: true,
            message: __('messages.delivery_zone_found'),
            data: new DeliveryZoneResource($zone)
        );
    }

    /**
     * Check if a location is deliverable.
     */
    #[QueryParameter('latitude', description: 'Latitude coordinate of the location.', type: 'float', example: 40.7128)]
    #[QueryParameter('longitude', description: 'Longitude coordinate of the location.', type: 'float', example: -74.0060)]
    public function checkDelivery(Request $request): JsonResponse
    {
        $request->validate([
            'latitude' => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
            'radiuskm' => 'nullable|numeric|min:0',
        ], [
            'latitude.required' => __('messages.latitude_required'),
            'latitude.numeric' => __('messages.latitude_numeric'),
            'latitude.between' => __('messages.latitude_between'),
            'longitude.required' => __('messages.longitude_required'),
            'longitude.numeric' => __('messages.longitude_numeric'),
            'longitude.between' => __('messages.longitude_between'),
        ]);

        $latitude = (float)$request->input('latitude');
        $longitude = (float)$request->input('longitude');
        $radiusKm = $request->input('radiuskm');
        $radiusKm = ($radiusKm !== null && (float)$radiusKm <= 0) ? null : ($radiusKm !== null ? (float)$radiusKm : null);

        // Validate coordinates
        if (!DeliveryZoneService::validateCoordinates($latitude, $longitude)) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.invalid_coordinates'),
                data: []
            );
        }

        // Check if delivery exists at the given coordinates
        $isDeliverable = DeliveryZoneService::existsAtPoint($latitude, $longitude, $radiusKm);

        // Get additional zone information
        $zoneInfo = DeliveryZoneService::getZonesAtPoint($latitude, $longitude, $radiusKm);

        $response = [
            'is_deliverable' => $isDeliverable,
            'zone_count' => $zoneInfo['zone_count'],
            'zone' => $zoneInfo['zone'],
            'zone_id' => $zoneInfo['zone_id'],
            'coordinates' => [
                'latitude' => $latitude,
                'longitude' => $longitude,
            ]
        ];

        $message = $isDeliverable
            ? __('labels.delivery_available')
            : __('labels.delivery_not_available');

        return ApiResponseType::sendJsonResponse(
            success: true,
            message: $message,
            data: $response
        );
    }

    /**
     * Store a newly created delivery zone.
     */
    public function store(StoreDeliveryZoneRequest $request): JsonResponse
    {
        try {
            $validatedData = $request->validated();
            $tempZone = new DeliveryZone($validatedData);
            $overlapCheck = DeliveryZoneService::checkZoneOverlap($tempZone);
            if ($overlapCheck['has_overlap']) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: __('messages.delivery_zone_overlap_error'),
                    data: ['overlapping_zones' => array_map(fn($o) => $o['zone']->name, $overlapCheck['overlapping_zones'])]
                );
            }

            $boundaryJson = null;
            if (!empty($validatedData['boundary_json'])) {
                $boundaryJson = json_decode($validatedData['boundary_json'], true);
            }

            // echo auth()->id(); die;

            DB::beginTransaction();
            $deliveryZone = DeliveryZone::create([
                'name' => $validatedData['name'],
                'center_latitude' => $validatedData['center_latitude'],
                'center_longitude' => $validatedData['center_longitude'],
                'delivery_time_per_km' => $validatedData['delivery_time_per_km'] ?? 0,
                'buffer_time' => $validatedData['buffer_time'] ?? 0,
                'radius_km' => $validatedData['radius_km'],
                'boundary_json' => $boundaryJson,
                'status' => $validatedData['status'] ?? ActiveInactiveStatusEnum::ACTIVE(),
                'rush_delivery_enabled' => $validatedData['rush_delivery_enabled'] ?? false,
                'rush_delivery_time_per_km' => $validatedData['rush_delivery_time_per_km'] ?? null,
                'rush_delivery_charges' => $validatedData['rush_delivery_charges'] ?? null,
                'regular_delivery_charges' => $validatedData['regular_delivery_charges'] ?? 0,
                'free_delivery_amount' => $validatedData['free_delivery_amount'] ?? null,
                'distance_based_delivery_charges' => $validatedData['distance_based_delivery_charges'] ?? null,
                'per_store_drop_off_fee' => $validatedData['per_store_drop_off_fee'] ?? null,
                'handling_charges' => $validatedData['handling_charges'] ?? null,
                'delivery_boy_base_fee' => $validatedData['delivery_boy_base_fee'] ?? null,
                'delivery_boy_per_store_pickup_fee' => $validatedData['delivery_boy_per_store_pickup_fee'] ?? null,
                'delivery_boy_distance_based_fee' => $validatedData['delivery_boy_distance_based_fee'] ?? null,
                'delivery_boy_per_order_incentive' => $validatedData['delivery_boy_per_order_incentive'] ?? null,
                'created_by' => auth()->id(),
            ]);
            DB::commit();

            return ApiResponseType::sendJsonResponse(
                success: true,
                message: __('messages.delivery_zone_created_successfully'),
                data: new DeliveryZoneResource($deliveryZone),
                status: 201
            );
        } catch (\Exception $e) {
            DB::rollBack();
            Log::error('Error creating delivery zone', ['error' => $e->getMessage()]);
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.delivery_zone_creation_error'),
                data: config('app.debug') ? $e->getMessage() : __('messages.internal_server_error')
            );
        }
    }

    /**
     * Update the specified delivery zone.
     */
    public function update(UpdateDeliveryZoneRequest $request, int $id): JsonResponse
    {
        try {
            $deliveryZone = DeliveryZone::findOrFail($id);
            $validatedData = $request->validated();

            $tempZone = new DeliveryZone($validatedData);
            $overlapCheck = DeliveryZoneService::checkZoneOverlap($tempZone, $id);
            if ($overlapCheck['has_overlap']) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: __('messages.delivery_zone_overlap_error'),
                    data: ['overlapping_zones' => array_map(fn($o) => $o['zone']->name, $overlapCheck['overlapping_zones'])]
                );
            }

            $boundaryJson = null;
            if (!empty($validatedData['boundary_json'])) {
                $boundaryJson = json_decode($validatedData['boundary_json'], true);
            }

            $deliveryZone->update([
                'name' => $validatedData['name'],
                'center_latitude' => $validatedData['center_latitude'],
                'center_longitude' => $validatedData['center_longitude'],
                'delivery_time_per_km' => $validatedData['delivery_time_per_km'] ?? 0,
                'buffer_time' => $validatedData['buffer_time'] ?? 0,
                'radius_km' => $validatedData['radius_km'],
                'boundary_json' => $boundaryJson,
                'status' => $validatedData['status'],
                'rush_delivery_enabled' => $validatedData['rush_delivery_enabled'] ?? false,
                'rush_delivery_time_per_km' => $validatedData['rush_delivery_time_per_km'] ?? null,
                'rush_delivery_charges' => $validatedData['rush_delivery_charges'] ?? null,
                'regular_delivery_charges' => $validatedData['regular_delivery_charges'] ?? 0,
                'free_delivery_amount' => $validatedData['free_delivery_amount'] ?? null,
                'distance_based_delivery_charges' => $validatedData['distance_based_delivery_charges'] ?? null,
                'per_store_drop_off_fee' => $validatedData['per_store_drop_off_fee'] ?? null,
                'handling_charges' => $validatedData['handling_charges'] ?? null,
                'delivery_boy_base_fee' => $validatedData['delivery_boy_base_fee'] ?? null,
                'delivery_boy_per_store_pickup_fee' => $validatedData['delivery_boy_per_store_pickup_fee'] ?? null,
                'delivery_boy_distance_based_fee' => $validatedData['delivery_boy_distance_based_fee'] ?? null,
                'delivery_boy_per_order_incentive' => $validatedData['delivery_boy_per_order_incentive'] ?? null,
            ]);

            return ApiResponseType::sendJsonResponse(
                success: true,
                message: __('messages.delivery_zone_updated_successfully'),
                data: new DeliveryZoneResource($deliveryZone->fresh())
            );
        } catch (ModelNotFoundException) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.delivery_zone_not_found'),
                data: [],
                status: 404
            );
        } catch (\Exception $e) {
            Log::error('Error updating delivery zone', ['error' => $e->getMessage(), 'id' => $id]);
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.delivery_zone_update_error'),
                data: config('app.debug') ? $e->getMessage() : __('messages.internal_server_error')
            );
        }
    }

    /**
     * Remove the specified delivery zone.
     */
    public function destroy(int $id): JsonResponse
    {
        try {
            $deliveryZone = DeliveryZone::findOrFail($id);

            $deliveryBoysCount = $deliveryZone->deliveryBoys()->count();
            if ($deliveryBoysCount > 0) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: __('messages.cannot_delete_delivery_zone_has_delivery_boys', ['count' => $deliveryBoysCount]),
                    data: ['delivery_boys_count' => $deliveryBoysCount]
                );
            }

            $deliveryZone->delete();

            return ApiResponseType::sendJsonResponse(
                success: true,
                message: __('messages.delivery_zone_deleted_successfully'),
                data: []
            );
        } catch (ModelNotFoundException) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.delivery_zone_not_found'),
                data: [],
                status: 404
            );
        } catch (\Exception $e) {
            Log::error('Error deleting delivery zone', ['error' => $e->getMessage(), 'id' => $id]);
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('messages.delivery_zone_deletion_error'),
                data: config('app.debug') ? $e->getMessage() : __('messages.internal_server_error')
            );
        }
    }

    /**
     * Get stores by map bounds
     */
    public function storesByMap(Request $request): JsonResponse
    {
        $request->validate([
            'ne_lat' => 'required|numeric',
            'ne_lng' => 'required|numeric',
            'sw_lat' => 'required|numeric',
            'sw_lng' => 'required|numeric',
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
        ]);


            $stores = DeliveryZoneService::getStoresByBounds(
                $request->ne_lat,
                $request->ne_lng,
                $request->sw_lat,
                $request->sw_lng,
                $request->latitude,
                $request->longitude
            );

        return ApiResponseType::sendJsonResponse(
            success: $stores['success'],
            message: $stores['message'],
            data: $stores['data']
        );
    }
}
