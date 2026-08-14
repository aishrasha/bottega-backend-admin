<?php

namespace App\Services;

use App\Enums\SpatieMediaCollectionName;
use App\Events\Seller\SellerRegistered;
use App\Models\Country;
use App\Models\Seller;
use App\Models\User;
use App\Models\Store;
use Illuminate\Support\Str;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Throwable;

class SellerService
{
    /**
     * Create a new seller
     *
     * @param array $data
     * @param array $files
     * @return Seller
     * @throws Throwable
     */
    public function createSeller(array $data, array $files = []): Seller
    {
        DB::beginTransaction();
        try {
            $user = $this->resolveOrCreateUser($data);

            $sellerData = $this->prepareSellerData($data, $user->id);
            $seller = Seller::create($sellerData);

            $user->assignRole('seller');

            $this->handleMediaUploads($seller, $files);

            $this->createInitialStoreForSeller($seller, $data);

            DB::commit();

            event(new SellerRegistered($seller, $user));

            $seller->business_license = $seller->getFirstMediaUrl(SpatieMediaCollectionName::BUSINESS_LICENSE()) ?: null;
            $seller->articles_of_incorporation = $seller->getFirstMediaUrl(SpatieMediaCollectionName::ARTICLES_OF_INCORPORATION()) ?: null;
            $seller->national_identity_card = $seller->getFirstMediaUrl(SpatieMediaCollectionName::NATIONAL_IDENTITY_CARD()) ?: null;
            $seller->authorized_signature = $seller->getFirstMediaUrl(SpatieMediaCollectionName::AUTHORIZED_SIGNATURE()) ?: null;

            $seller->unsetRelation('media');
            $seller->makeHidden('media');
            $seller->load('stores');

            return $seller;
        } catch (Throwable $e) {
            DB::rollBack();
            throw $e;
        }
    }

    /**
     * Resolve existing user or create new one
     *
     * @param array $data
     * @return User
     * @throws \Exception
     */
    protected function resolveOrCreateUser(array $data): User
    {
        if (isset($data['user_id'])) {
            $user = User::find($data['user_id']);

            if (!$user) {
                throw new \Exception('User not found', 404);
            }

            if (Seller::where('user_id', $user->id)->exists()) {
                throw new \Exception('Seller already exists for this user', 422);
            }

            return $user;
        }

        $userName = trim(($data['first_name'] ?? '') . ' ' . ($data['last_name'] ?? ''));

        return User::create([
            'name' => $userName,
            'email' => $data['email'] ?? null,
            'mobile' => $data['mobile'] ?? null,
            'password' => $data['password'] ?? null,
            'status' => 'active',
            'access_panel' => 'seller',
        ]);
    }

    /**
     * Prepare seller data for creation
     *
     * @param array $data
     * @param int $userId
     * @return array
     */
    protected function prepareSellerData(array $data, int $userId): array
    {
        $sellerData = collect($data)->except([
            'name', 'first_name', 'last_name', 'email', 'mobile', 'password', 'user_id',
            'business_license', 'articles_of_incorporation',
            'national_identity_card', 'authorized_signature',
            'store_name', 'tax_number', 'vat_number', 'routing_number', 'iban_number', 'stripe_number'
        ])->toArray();

        $countryName = isset($sellerData['country']) ? trim((string)$sellerData['country']) : null;

        if (!empty($countryName)) {
            $country = Country::where('name', $countryName)->first();
            if (!$country) {
                throw new \Exception('Please add correct country name', 422);
            }
            if (!empty($country->phonecode)) {
                $sellerData['country_code'] = $country->phonecode;
            }
        }

        $sellerData['user_id'] = $userId;

        return $sellerData;
    }

    /**
     * Create initial store for seller
     *
     * @param Seller $seller
     * @param array $data
     * @return Store
     */
    protected function createInitialStoreForSeller(Seller $seller, array $data): Store
    {
        $storeName = $data['name'] ?? $data['store_name'] ?? '';

        $verificationStatus = !empty($data['verification_status']) ? $data['verification_status'] : 'not_approved';
        if ($verificationStatus instanceof \BackedEnum) {
            $verificationStatus = $verificationStatus->value;
        }

        $visibilityStatus = !empty($data['visibility_status']) ? $data['visibility_status'] : 'draft';
        if ($visibilityStatus instanceof \BackedEnum) {
            $visibilityStatus = $visibilityStatus->value;
        }

        return Store::create([
            'seller_id' => $seller->id,
            'name' => $storeName,
            'slug' => Str::slug($storeName . '-' . Str::random(5)),
            'address' => $data['address'] ?? '',
            'city' => $data['city'] ?? '',
            'landmark' => $data['landmark'] ?? '',
            'state' => $data['state'] ?? '',
            'zipcode' => $data['zipcode'] ?? '',
            'country' => $data['country'] ?? '',
            'country_code' => $seller->country_code ?? '34',
            'latitude' => $data['latitude'] ?? 0,
            'longitude' => $data['longitude'] ?? 0,
            'contact_email' => $data['email'] ?? '',
            'contact_number' => $data['mobile'] ?? '',
            'tax_number' => $data['tax_number'] ?? $data['vat_number'] ?? '',
            'iban_number' => $data['iban_number'] ?? '',
            'stripe_number' => $data['stripe_number'] ?? '',
            'routing_number' => $data['routing_number'] ?? '0',
            'bank_account_type' => '',
            'currency_code' => '',
            'about_us' => '',
            'timing' => $data['timing'] ?? [
                ['day' => 'monday', 'status' => true, 'open' => '08:00', 'close' => '19:00'],
                ['day' => 'tuesday', 'status' => true, 'open' => '08:00', 'close' => '19:00'],
                ['day' => 'wednesday', 'status' => true, 'open' => '08:00', 'close' => '19:00'],
                ['day' => 'thursday', 'status' => true, 'open' => '08:00', 'close' => '19:00'],
                ['day' => 'friday', 'status' => true, 'open' => '08:00', 'close' => '19:00'],
                ['day' => 'saturday', 'status' => true, 'open' => '08:00', 'close' => '19:00'],
                ['day' => 'sunday', 'status' => false, 'open' => '', 'close' => ''],
            ],
            'available_days' => $data['available_days'] ?? [
                'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'
            ],
            'time_slots' => $data['time_slots'] ?? [
                ['start' => '08:00', 'end' => '12:00'],
                ['start' => '13:00', 'end' => '19:00']
            ],
            'metadata' => [],
            'verification_status' => $verificationStatus,
            'visibility_status' => $visibilityStatus,
        ]);
    }

    /**
     * Handle media uploads for seller
     *
     * @param Seller $seller
     * @param array $files
     * @return void
     */
    protected function handleMediaUploads(Seller $seller, array $files): void
    {
        $collections = [
            'business_license',
            'articles_of_incorporation',
            'national_identity_card',
            'authorized_signature'
        ];

        foreach ($collections as $collection) {
            if (isset($files[$collection]) && $files[$collection] instanceof UploadedFile) {
                $seller->addMedia($files[$collection])->toMediaCollection($collection);
            }
        }
    }
}

