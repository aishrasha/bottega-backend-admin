<?php

namespace App\Http\Controllers\Api\Seller;

use App\Enums\Seller\SellerVerificationStatusEnum;
use App\Enums\Seller\SellerVisibilityStatusEnum;
use App\Http\Requests\Seller\StoreSellerRequest;
use App\Services\SellerService;
use App\Traits\AuthTrait;
use App\Types\Api\ApiResponseType;
use Dedoc\Scramble\Attributes\Group;
use Illuminate\Http\JsonResponse;
use Illuminate\Validation\ValidationException;
use App\Models\Setting;

#[Group('Seller Authentication')]
class SellerAuthApiController
{
    use AuthTrait;

    protected string $role = 'seller';

    protected $sellerService;

    public function __construct(SellerService $sellerService)
    {
        $this->sellerService = $sellerService;
    }

    /**
     * creating sellers API
     */
    public function createSeller(StoreSellerRequest $request): JsonResponse
    {
        // Restrict seller self-registration in Single Vendor mode
        if (Setting::isSystemVendorTypeSingle()) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: __('labels.seller_registration_disabled'),
                status: 403
            );
        }

        try {
            $validated = $request->validated();
            if (empty($validated['verification_status'])) {
                $validated['verification_status'] = SellerVerificationStatusEnum::NotApproved();
            }
            if (empty($validated['visibility_status'])) {
                $validated['visibility_status'] = SellerVisibilityStatusEnum::Draft();
            }
            $seller = $this->sellerService->createSeller(
                $validated,
                $request->allFiles()
            );

            return ApiResponseType::sendJsonResponse(
                true,
                __('labels.seller_created_successfully'),
                $seller,
                201
            );
        } catch (ValidationException $e) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: $e->validator->errors()->first() ?: __('labels.validation_failed'),
                data: null,
                status: 422
            );
        } catch (\Throwable $e) {
            $statusCode = ($e->getCode() >= 400 && $e->getCode() <= 599) ? (int)$e->getCode() : 422;
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: $e->getMessage() ?: __('labels.seller_creation_failed'),
                data: null,
                status: $statusCode
            );
        }
    }
}
