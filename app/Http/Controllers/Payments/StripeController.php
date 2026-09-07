<?php

namespace App\Http\Controllers\Payments;

use App\Enums\Payment\PaymentTypeEnum;
use App\Enums\PaymentStatusEnum;
use App\Enums\SettingTypeEnum;
use App\Enums\Subscription\SellerSubscriptionStatusEnum;
use App\Enums\Subscription\SubscriptionTransactionStatusEnum;
use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\OrderPaymentTransaction;
use App\Models\Wallet;
use App\Models\WalletTransaction;
use App\Services\SettingService;
use App\Types\Api\ApiResponseType;
use Exception;
use Illuminate\Contracts\View\Factory;
use Illuminate\Contracts\View\View;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use App\Models\SubscriptionTransaction;
use App\Models\SellerSubscription;
use App\Models\Store;
use Stripe\Account;
use Stripe\AccountLink;
use Stripe\PaymentIntent;
use Stripe\Refund;
use Stripe\Stripe;
use Stripe\Webhook;

class StripeController extends Controller
{

    private string $secretKey;
    private string $webhookSecret;
    private string $publishableKey;

    public function __construct(SettingService $settingService)
    {
        $setting = $settingService->getSettingByVariable(SettingTypeEnum::PAYMENT());

        $secret = !empty($setting->value['stripeSecretKey'] ?? null)
            ? $setting->value['stripeSecretKey']
            : env('STRIPE_SECRET_KEY', '');

        $publishable = !empty($setting->value['stripePublishableKey'] ?? null)
            ? $setting->value['stripePublishableKey']
            : env('STRIPE_PUBLISHABLE_KEY', '');

        $webhook = !empty($setting->value['stripeWebhookSecretKey'] ?? null)
            ? $setting->value['stripeWebhookSecretKey']
            : env('STRIPE_WEBHOOK_SECRET', '');

        // Auto-fix if Secret Key and Publishable Key were accidentally swapped in Admin Panel or .env
        $cleanSecret = trim((string)$secret);
        $cleanPublishable = trim((string)$publishable);

        if (str_starts_with($cleanSecret, 'pk_') || str_starts_with($cleanPublishable, 'sk_') || str_starts_with($cleanPublishable, 'rk_')) {
            if (str_starts_with($cleanPublishable, 'sk_') || str_starts_with($cleanPublishable, 'rk_')) {
                $temp = $cleanSecret;
                $cleanSecret = $cleanPublishable;
                $cleanPublishable = $temp;
            }
        }

        $this->secretKey = $cleanSecret;
        $this->publishableKey = $cleanPublishable;
        $this->webhookSecret = trim((string)$webhook);
    }

    public function createOrderPaymentIntent(Request $request): JsonResponse
    {
        try {
            $request->validate([
                'amount' => 'required|numeric|min:1',
                'currency' => 'nullable|string|size:3',
                'store_id' => 'nullable|exists:stores,id',
                'application_fee' => 'nullable|numeric|min:0',
            ]);
            Stripe::setApiKey($this->secretKey);

            $intentData = [
                'amount' => (int)round($request->amount * 100), // amount in cents
                'currency' => $request->currency ?? 'usd',
                'metadata' => [
                    'user_id' => auth()->id(),
                    'type' => 'order_payment',
                ],
            ];

            // Route payout to store's Stripe Connect Account (stripe_number)
            if ($request->filled('store_id')) {
                $store = Store::find($request->store_id);
                if ($store && !empty($store->stripe_number)) {
                    $intentData['transfer_data'] = [
                        'destination' => $store->stripe_number,
                    ];
                    if ($request->filled('application_fee')) {
                        $intentData['application_fee_amount'] = (int)round($request->application_fee * 100);
                    }
                    $intentData['metadata']['store_id'] = (string)$store->id;
                }
            }

            $paymentIntent = PaymentIntent::create($intentData);

            return ApiResponseType::sendJsonResponse(
                success: true,
                message: 'labels.payment_intent_created_successfully',
                data: ['clientSecret' => $paymentIntent->client_secret]
            );
        } catch (\Exception $e) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: 'messages.something_went_wrong',
                data: ['error' => $e->getMessage()]
            );
        }
    }

    /**
     * Render a web view for paying a subscription transaction via Stripe Elements
     */
    public function showSubscriptionPaymentPage(string $transaction): Factory|View
    {
        $txn = SubscriptionTransaction::with('plan')
            ->where('uuid', $transaction)
            ->firstOrFail();

        if ((string)$txn->payment_gateway !== (string)PaymentTypeEnum::STRIPE()) {
            abort(404);
        }

        if ((string)$txn->status !== 'pending') {
            return view('payments.subscription-status', ['transaction' => $txn]);
        }

        Stripe::setApiKey($this->secretKey);

        // Ensure PaymentIntent exists
        $paymentIntentId = $txn->transaction_id;
        if (empty($paymentIntentId)) {
            $intentRes = $this->createSubscriptionPaymentIntent([
                'amount' => (float)$txn->amount,
                'description' => 'Subscription: ' . (optional($txn->plan)->name ?? 'Plan'),
                'subscription_transaction_id' => $txn->id,
                'seller_subscription_id' => $txn->seller_subscription_id,
                'seller_id' => $txn->seller_id,
                'user_id' => auth()->id(),
            ]);
            if (!($intentRes['success'] ?? false)) {
                abort(400, $intentRes['message'] ?? 'Unable to initialize Stripe payment');
            }
            $paymentIntentId = $intentRes['data']['id'] ?? null;
            if ($paymentIntentId) {
                $txn->transaction_id = $paymentIntentId;
                $txn->save();
            }
        }

        // Retrieve client secret
        $intent = PaymentIntent::retrieve($paymentIntentId);
        $clientSecret = $intent->client_secret;

        return view('payments.subscription-payment', [
            'gateway' => 'stripe',
            'publishableKey' => $this->publishableKey,
            'clientSecret' => $clientSecret,
            'amount' => (float)$txn->amount,
            'currency' => $intent->currency ?? 'usd',
            'transactionId' => $txn->id,
            'transactionUuid' => $txn->uuid,
            'sellerId' => $txn->seller_id,
            'subscriptionId' => $txn->seller_subscription_id,
            'plan' => $txn->plan,
            'planName' => optional($txn->plan)->name ?? 'Subscription Plan',
            'payButtonLabel' => __('labels.pay_with_stripe'),
        ]);
    }

    /**
     * Create a PaymentIntent for subscription purchases
     */
    public function createSubscriptionPaymentIntent(array $data): array
    {
        try {
            $validated = validator(
                $data,
                [
                    'amount' => 'required|numeric|min:1',
                    'currency' => 'nullable|string',
                    'description' => 'nullable|string',
                    'subscription_transaction_id' => 'required|integer',
                    'seller_subscription_id' => 'required|integer',
                    'seller_id' => 'required|integer',
                    'user_id' => 'nullable|integer',
                ]
            )->validate();

            Stripe::setApiKey($this->secretKey);

            $paymentIntent = PaymentIntent::create([
                'amount' => (int)round($validated['amount'] * 100),
                'currency' => $validated['currency'] ?? 'usd',
                'description' => $validated['description'] ?? 'Seller Subscription',
                'metadata' => [
                    'type' => 'subscription_payment',
                    'subscription_transaction_id' => (string)$validated['subscription_transaction_id'],
                    'seller_subscription_id' => (string)$validated['seller_subscription_id'],
                    'seller_id' => (string)$validated['seller_id'],
                    'user_id' => (string)($validated['user_id'] ?? ''),
                ],
            ]);

            return [
                'success' => true,
                'message' => 'Payment intent created successfully',
                'data' => [
                    'id' => $paymentIntent->id,
                    'clientSecret' => $paymentIntent->client_secret,
                ],
            ];
        } catch (\Exception $e) {
            return [
                'success' => false,
                'message' => $e->getMessage(),
                'data' => null,
            ];
        }
    }

    public function createWalletRechargeOrderPaymentIntent(array $data): array
    {
        try {
            $validated = validator(
                $data,
                [
                    'amount' => 'required|numeric|min:1',
                    'currency' => 'nullable|string',
                    'description' => 'nullable|string',
                    'transaction_id' => 'required|string',
                ]
            )->validate();
            Stripe::setApiKey($this->secretKey);

            $paymentIntent = PaymentIntent::create([
                'amount' => $validated['amount'] * 100, // amount in cents (₹100 = 10000)
                'currency' => $validated['currency'] ?? 'usd',
                'metadata' => [
                    'user_id' => auth()->id(),
                    'type' => 'wallet_recharge', // Specify wallet recharge
                    'transaction_id' => $validated['transaction_id'],
                ],
            ]);

            return [
                'success' => true,
                'message' => 'Payment intent created successfully',
                'data' => ['clientSecret' => $paymentIntent->client_secret],
            ];
        } catch (\Exception $e) {
            return [
                'success' => false,
                'message' => $e->getMessage(),
                'data' => null,
            ];
        }
    }

    public function verifyPayment(string $paymentIntentId): array
    {
        try {
            Stripe::setApiKey($this->secretKey);

            // Retrieve PaymentIntent from Stripe
            $paymentIntent = PaymentIntent::retrieve($paymentIntentId);

            // Check status
            if ($paymentIntent->status === 'succeeded') {
                return [
                    'success' => true,
                    'message' => 'Payment verified successfully',
                    'data' => $paymentIntent,
                ];
            }

            return [
                'success' => false,
                'message' => "Payment not completed, status: {$paymentIntent->status}",
                'data' => $paymentIntent,
            ];
        } catch (\Exception $e) {
            return [
                'success' => false,
                'message' => $e->getMessage(),
                'data' => null,
            ];
        }
    }

    public function handleWebhook(Request $request): JsonResponse
    {
        $payload = $request->getContent();
        $signature = $request->header('Stripe-Signature');
        $endpointSecret = $this->webhookSecret;

        //        Log::info("Stripe Webhook Payload: " . $payload);

        DB::beginTransaction();
        try {
            // Verify webhook signature
            $event = Webhook::constructEvent($payload, $signature, $endpointSecret);
            $data = $event->data->object;


            Log::info("Stripe Webhook Payload: " . $data);
            $paymentType = $data->metadata->type ?? 'order_payment';
            $transaction = $this->findTransaction(paymentType: $paymentType, data: $data);

            Log::info("webhook " . ($transaction ? "transaction found" : "transaction not found"));
            Log::info("Stripe Event Type: " . $event->type);


            $this->handleWebhookEvent($event, $paymentType, $data, $transaction);

            DB::commit();
            return response()->json(['status' => 'success'], 200);
        } catch (\Exception $e) {
            DB::rollBack();
            Log::info("Stripe Webhook Payload: " . $payload);
            Log::error("Stripe Webhook Error: " . $e->getMessage());
            return response()->json(['error' => 'Server Error'], 500);
        }
    }

    private function handleWebhookEvent(object $event, string $paymentType, object $data, $transaction): void
    {
        switch ($event->type) {
            case 'account.updated':
                $this->handleAccountUpdated($data);
                break;

            case 'payment_intent.succeeded':
                $this->handlePaymentSucceeded(paymentType: $paymentType, data: $data, transaction: $transaction);
                break;

            case 'payment_intent.payment_failed':
                $this->handlePaymentFailed($paymentType, $transaction, $event);
                break;

            case 'payment_intent.amount_capturable_updated':
                // Equivalent to Razorpay 'authorized' event
                Log::info('event payment_intent.amount_capturable_updated Payment authorized (amount capturable updated)', ['payment_id' => $transactionId ?? ""]);
                break;

            case 'charge.refunded':
                $this->handleRefund($paymentType, $transaction, $data);
                break;

            default:
                Log::warning("Unhandled Stripe Webhook Event: {$event->type}");
                break;
        }
    }

    private function handlePaymentSucceeded(string $paymentType, object $data, $transaction): void
    {
        $paymentId = $data->id;
        $userId = $data->metadata->user_id ?? null;
        if ($userId === null) {
            Log::warning('event payment_intent.succeeded Missing user_id in metadata', ['payment_id' => $paymentId]);
        }
        if ($paymentType === 'wallet_recharge') {
            $transaction->update([
                'transaction_reference' => $paymentId,
                'amount' => $data->amount_received / 100,
                'currency_code' => $data->currency,
                'description' => 'Wallet Recharge Payment Captured'
            ]);
            $result = Wallet::captureRecharge($transaction->id);
            if (!$result['success']) {
                Log::error("Wallet Recharge Failed: " . $result['message']);
                return;
            }
            Log::info("Wallet Recharge Completed: payment succeeded");
            return;
        }

        if ($paymentType === 'subscription_payment' && $transaction instanceof SubscriptionTransaction) {
            // Mark subscription transaction completed and activate subscription
            $transaction->update([
                'status' => SubscriptionTransactionStatusEnum::COMPLETED(),
                'transaction_id' => $paymentId,
                'amount' => ($data->amount_received ?? 0) / 100,
            ]);
            $subscription = SellerSubscription::find($transaction->seller_subscription_id);
            if ($subscription) {
                $subscription->status = SellerSubscriptionStatusEnum::ACTIVE();
                $subscription->price_paid = $transaction->amount;
                $subscription->save();
            }
            Log::info('Subscription payment succeeded', ['payment_id' => $paymentId, 'transaction_id' => $transaction->id]);
            return;
        }
        $paymentData = [
            'amount' => $data->amount_received / 100,
            'currency' => $data->currency,
            'data' => $data->toArray(),
            'order_id' => $transaction->order_id ?? null,
            'user_id' => $userId
        ];
        OrderPaymentTransaction::saveTransaction(data: $paymentData, paymentId: $paymentId, paymentMethod: PaymentTypeEnum::STRIPE(), paymentStatus: PaymentStatusEnum::COMPLETED());

        Log::info('event payment_intent.succeeded Payment succeeded', ['payment_id' => $paymentId]);

        if ($transaction !== null && $transaction->order_id !== null) {
            Order::capturePayment($transaction->order_id);
            OrderItem::capturePayment($transaction->order_id);
            Log::info("event payment_intent.succeeded Order Updated After Payment Succeeded: {$transaction->order_id}");
        }
    }

    private function handlePaymentFailed(string $paymentType, $transaction, $event): void
    {
        if ($transaction === null) {
            return;
        }

        if ($paymentType === 'wallet_recharge') {
            $transaction->update([
                'status' => PaymentStatusEnum::FAILED(),
                'message' => $event,
            ]);
            Log::info('Wallet Recharge Failed', ['payment_id' => $transaction->id]);
        } elseif ($paymentType === 'subscription_payment' && $transaction instanceof SubscriptionTransaction) {
            $transaction->update([
                'status' => SubscriptionTransactionStatusEnum::FAILED(),
            ]);
            $subscription = SellerSubscription::find($transaction->seller_subscription_id);
            if ($subscription) {
                $subscription->status = SellerSubscriptionStatusEnum::CANCELLED();
                $subscription->save();
            }
            Log::info('Subscription Payment Failed', ['subscription_id' => $transaction->seller_subscription_id]);
        } else {
            $transaction->update([
                'payment_status' => PaymentStatusEnum::FAILED(),
                'message' => 'Payment Failed'
            ]);

            if ($transaction->order_id !== null) {
                Order::paymentFailed($transaction->order_id);
                OrderItem::paymentFailed($transaction->order_id);
            }

            Log::warning('event payment_intent.payment_failed Payment failed', ['payment_id' => $transactionId ?? ""]);
        }
    }

    private function handleRefund(string $paymentType, $transaction, object $data): void
    {
        Log::info(" data = " . $data);
        if ($transaction === null) {
            Log::warning('event refund.updated Transaction not found for refund update', ['payment_id' => $data->id ?? null]);
            return;
        }
        if ($paymentType === 'wallet_recharge') {
            $refundAmount = $data->amount_refunded / 100;
            $result = Wallet::captureRefund(transactionId: $transaction->id, refundAmount: $refundAmount);
            if (!$result['success']) {
                Log::error("Wallet Refund Failed: " . $result['message']);
                return;
            }
            Log::info('event refund.processed Wallet Refund Processed', ['payment_id' => $transaction->transaction_reference ?? null]);
            return;
        }
        $transaction->update([
            'payment_status' => PaymentStatusEnum::REFUNDED(),
            'message' => "Payment Refunded",
            'payment_details' => $data
        ]);
        Log::info('event charge.refunded Payment Refunded', ['payment_id' => $transaction->id]);
    }

    private function findTransaction(string $paymentType, object $data)
    {
        if ($paymentType === 'order_payment') {
            $transactionId = $data->id ?? null;
            return OrderPaymentTransaction::where('transaction_id', $transactionId)->first();
        }

        if ($paymentType === 'wallet_recharge') {
            $transactionId = $data->metadata->transaction_id ?? '';
            $transaction = WalletTransaction::find($transactionId);

            if (!$transaction) {
                Log::warning("Wallet Transaction not found for ID: {$transactionId}");
                throw new Exception('Wallet Transaction not found');
            }

            return $transaction;
        }

        if ($paymentType === 'subscription_payment') {
            $subscriptionTxnId = $data->metadata->subscription_transaction_id ?? '';
            if (!$subscriptionTxnId) {
                return null;
            }
            return SubscriptionTransaction::find($subscriptionTxnId);
        }

        return null;
    }


    public function refundPayment($paymentIntentId, $amount = null): array
    {
        try {
            Stripe::setApiKey($this->secretKey);

            $params = [
                'payment_intent' => $paymentIntentId,
            ];

            // If partial refund
            if ($amount) {
                $params['amount'] = $amount * 100; // Convert to cents
            }

            $refund = Refund::create($params);

            return [
                'success' => true,
                'message' => 'Refund processed successfully',
                'data' => $refund,
            ];
        } catch (\Exception $e) {
            return [
                'success' => false,
                'message' => $e->getMessage(),
            ];
        }
    }

    /**
     * 1. Create a Stripe Connect Express Account for a Store / Seller
     */
    public function createConnectAccount(Request $request): JsonResponse
    {
        try {
            $user = auth()->user();
            $seller = $user?->seller();

            if (!$seller) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'Unauthorized: Seller profile not found',
                    data: null
                );
            }

            $storeId = $request->input('store_id');
            $store = null;

            if ($storeId) {
                $store = Store::where('id', $storeId)->where('seller_id', $seller->id)->first();
                if (!$store) {
                    return ApiResponseType::sendJsonResponse(
                        success: false,
                        message: 'Unauthorized store access: This store does not belong to you',
                        data: null
                    );
                }
            } else {
                $store = Store::where('seller_id', $seller->id)->first();
            }

            if (!$store) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'No store found to connect with Stripe',
                    data: null
                );
            }

            Stripe::setApiKey($this->secretKey);

            // Create Express Account on Stripe if stripe_number is empty
            if (empty($store->stripe_number)) {
                $countryIso2 = $this->resolveIso2Country($request->input('country'), $store);
                $accountParams = [
                    'type' => 'express',
                    'country' => $countryIso2,
                    'capabilities' => [
                        'card_payments' => ['requested' => true],
                        'transfers' => ['requested' => true],
                    ],
                    'metadata' => [
                        'store_id' => (string)$store->id,
                        'seller_id' => (string)$store->seller_id,
                        'user_id' => (string)($user->id ?? ''),
                    ],
                ];

                $email = $this->resolveValidEmail($store, $user);
                if (!empty($email)) {
                    $accountParams['email'] = $email;
                }

                try {
                    $account = Account::create($accountParams);
                } catch (\Stripe\Exception\InvalidRequestException $e) {
                    if (str_contains(strtolower($e->getMessage()), 'cannot be created by platforms')) {
                        $accountParams['country'] = 'AU';
                        $account = Account::create($accountParams);
                    } else {
                        throw $e;
                    }
                }

                // Save generated Stripe Account ID into store's stripe_number field
                $store->stripe_number = $account->id;
                $store->save();
            }

            return ApiResponseType::sendJsonResponse(
                success: true,
                message: 'Stripe Connect account created successfully',
                data: [
                    'account_id' => $store->stripe_number,
                    'store_id' => $store->id,
                ]
            );
        } catch (Exception $e) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: $e->getMessage(),
                data: null
            );
        }
    }

    /**
     * 2. Generate Onboarding Link for Seller / Store KYC Verification
     */
    public function createAccountOnboardingLink(Request $request): JsonResponse
    {
        try {

            $user = auth()->user();

            $seller = $user?->seller();

            if (!$seller) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'Unauthorized: Seller profile not found',
                    data: null,
                    status: 401
                );
            }


            $storeId = $request->input('store_id');

            if ($storeId) {

                $store = Store::where('id', $storeId)
                    ->where('seller_id', $seller->id)
                    ->first();

                if (!$store) {
                    return ApiResponseType::sendJsonResponse(
                        success: false,
                        message: 'Unauthorized store access: This store does not belong to you',
                        data: null,
                        status: 403
                    );
                }
            } else {

                $store = Store::where('seller_id', $seller->id)
                    ->first();
            }

            if (!$store) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'No store found to connect with Stripe',
                    data: null,
                    status: 404
                );
            }


            Stripe::setApiKey($this->secretKey);


            $stripeAccountId = null;
            $existingAccountValid = false;


            if (!empty($store->stripe_number)) {

                try {

                    $account = Account::retrieve(
                        $store->stripe_number
                    );


                    if (!empty($account->id)) {

                        $stripeAccountId = $account->id;

                        $existingAccountValid = true;


                        if (
                            !empty($account->details_submitted) ||
                            !empty($account->payouts_enabled)
                        ) {


                            $metadata = is_array($store->metadata)
                                ? $store->metadata
                                : (
                                    json_decode(
                                        $store->metadata ?? '{}',
                                        true
                                    ) ?: []
                                );

                            $metadata['stripe_details_submitted'] =
                                (bool) $account->details_submitted;

                            $metadata['stripe_payouts_enabled'] =
                                (bool) $account->payouts_enabled;

                            $store->metadata = $metadata;

                            $store->save();


                            $loginLink = Account::createLoginLink(
                                $stripeAccountId
                            );

                            return ApiResponseType::sendJsonResponse(
                                success: true,
                                message: 'Store is already connected to Stripe Express',
                                data: [
                                    'is_connected' => true,
                                    'stripe_number' => $stripeAccountId,
                                    'dashboard_url' => $loginLink->url,
                                    'onboarding_url' => null,
                                    'url' => $loginLink->url,
                                ]
                            );
                        }
                    }
                } catch (\Throwable $e) {


                    $stripeAccountId = null;

                    $existingAccountValid = false;
                }
            }



            if (!$existingAccountValid) {

                /*
            |--------------------------------------------------------------------------
            | Resolve Country
            |--------------------------------------------------------------------------
            */
                $countryIso2 = $this->resolveIso2Country(
                    $request->input('country'),
                    $store
                );

                /*
            |--------------------------------------------------------------------------
            | Stripe Account Parameters
            |--------------------------------------------------------------------------
            */
                $accountParams = [
                    'type' => 'express',

                    'country' => $countryIso2,

                    'capabilities' => [
                        'card_payments' => [
                            'requested' => true,
                        ],

                        'transfers' => [
                            'requested' => true,
                        ],
                    ],

                    'metadata' => [
                        'store_id' => (string) $store->id,
                        'seller_id' => (string) $store->seller_id,
                    ],
                ];

                /*
            |--------------------------------------------------------------------------
            | Resolve Email
            |--------------------------------------------------------------------------
            */
                $email = $this->resolveValidEmail(
                    $store,
                    $user
                );

                if (!empty($email)) {
                    $accountParams['email'] = $email;
                }

                /*
            |--------------------------------------------------------------------------
            | Create Stripe Express Account
            |--------------------------------------------------------------------------
            */
                try {

                    $account = Account::create(
                        $accountParams
                    );
                } catch (\Stripe\Exception\InvalidRequestException $e) {

                    /*
                |--------------------------------------------------------------------------
                | Country fallback
                |--------------------------------------------------------------------------
                */
                    if (
                        str_contains(
                            strtolower($e->getMessage()),
                            'cannot be created by platforms'
                        )
                    ) {

                        $accountParams['country'] = 'AU';

                        $account = Account::create(
                            $accountParams
                        );
                    } else {

                        throw $e;
                    }
                }

                /*
            |--------------------------------------------------------------------------
            | Get New Stripe Account ID
            |--------------------------------------------------------------------------
            */
                $stripeAccountId = $account->id;

                /*
            |--------------------------------------------------------------------------
            | Save NEW Stripe Account ID
            |--------------------------------------------------------------------------
            */
                $store->stripe_number = $stripeAccountId;

                /*
            |--------------------------------------------------------------------------
            | Reset Stripe metadata
            |--------------------------------------------------------------------------
            */
                $metadata = is_array($store->metadata)
                    ? $store->metadata
                    : (
                        json_decode(
                            $store->metadata ?? '{}',
                            true
                        ) ?: []
                    );

                $metadata['stripe_details_submitted'] = false;

                $metadata['stripe_payouts_enabled'] = false;

                $store->metadata = $metadata;

                $store->save();
            }

            /*
        |--------------------------------------------------------------------------
        | STEP 4:
        | Make sure Stripe Account ID exists
        |--------------------------------------------------------------------------
        */
            if (empty($stripeAccountId)) {

                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'Unable to create or retrieve Stripe account',
                    data: null,
                    status: 500
                );
            }

            /*
        |--------------------------------------------------------------------------
        | STEP 5:
        | Onboarding Refresh URL
        |--------------------------------------------------------------------------
        */
            $refreshUrl = $request->input(
                'refresh_url',
                route('stripe.connect.return', ['store_id' => $store->id])
            );

            /*
        |--------------------------------------------------------------------------
        | STEP 6:
        | Onboarding Return URL
        |--------------------------------------------------------------------------
        */
            $returnUrl = $request->input(
                'return_url',
                route('stripe.connect.return', ['store_id' => $store->id])
            );

            /*
        |--------------------------------------------------------------------------
        | STEP 7:
        | Create Stripe Hosted Onboarding Link
        |--------------------------------------------------------------------------
        */
            $accountLink = AccountLink::create([
                'account' => $stripeAccountId,

                'refresh_url' => $refreshUrl,

                'return_url' => $returnUrl,

                'type' => 'account_onboarding',
            ]);

            /*
        |--------------------------------------------------------------------------
        | Resolve Seller Language / Locale
        |--------------------------------------------------------------------------
        */
            $sellerLocale = $request->input('locale')
                ?? $request->input('language')
                ?? $user->language
                ?? app()->getLocale()
                ?? 'it';

            $sellerLocale = strtolower(substr($sellerLocale, 0, 2));

            $onboardingUrl = $accountLink->url;
            if (!str_contains($onboardingUrl, 'locale=')) {
                $onboardingUrl .= (str_contains($onboardingUrl, '?') ? '&' : '?') . 'locale=' . $sellerLocale;
            }

            /*
        |--------------------------------------------------------------------------
        | STEP 8:
        | Return Response
        |--------------------------------------------------------------------------
        */
            return ApiResponseType::sendJsonResponse(
                success: true,
                message: 'Onboarding URL generated successfully',
                data: [
                    'is_connected' => false,

                    'stripe_number' => $stripeAccountId,

                    'dashboard_url' => null,

                    'onboarding_url' => $onboardingUrl,

                    'url' => $onboardingUrl,
                ]
            );
        } catch (\Stripe\Exception\ApiErrorException $e) {

            /*
        |--------------------------------------------------------------------------
        | Stripe API Error
        |--------------------------------------------------------------------------
        */
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: $e->getMessage(),
                data: null,
                status: 400
            );
        } catch (Exception $e) {

            /*
        |--------------------------------------------------------------------------
        | General Error
        |--------------------------------------------------------------------------
        */
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: $e->getMessage(),
                data: null,
                status: 500
            );
        }
    }

    /**
     * 3. Create Login Link for Seller / Store to Access Payout Dashboard
     */
    public function createExpressLoginLink(Request $request): JsonResponse
    {
        try {
            $user = auth()->user();
            $seller = $user?->seller();

            if (!$seller) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'Unauthorized: Seller profile not found',
                    data: null
                );
            }

            $storeId = $request->input('store_id');
            $store = null;

            if ($storeId) {
                $store = Store::where('id', $storeId)->where('seller_id', $seller->id)->first();
                if (!$store) {
                    return ApiResponseType::sendJsonResponse(
                        success: false,
                        message: 'Unauthorized store access: This store does not belong to you',
                        data: null
                    );
                }
            } else {
                $store = Store::where('seller_id', $seller->id)->first();
            }

            $stripeAccountId = $store->stripe_number ?? null;

            if (empty($stripeAccountId)) {
                return ApiResponseType::sendJsonResponse(
                    success: false,
                    message: 'You have not connected to Express, please try again later.',
                    data: null
                );
            }

            Stripe::setApiKey($this->secretKey);

            // Create login link for Express Dashboard
            $loginLink = Account::createLoginLink($stripeAccountId);

            return ApiResponseType::sendJsonResponse(
                success: true,
                message: 'Login link created successfully',
                data: ['url' => $loginLink->url]
            );
        } catch (Exception $e) {
            return ApiResponseType::sendJsonResponse(
                success: false,
                message: 'You have not connected to Express, please try again later.',
                data: null
            );
        }
    }

    /**
     * Alias for store-specific connect account creation
     */
    public function createStoreConnectAccount(Request $request): JsonResponse
    {
        return $this->createConnectAccount($request);
    }

    /**
     * Alias for store-specific login link creation
     */
    public function createStoreLoginLink(Request $request): JsonResponse
    {
        return $this->createExpressLoginLink($request);
    }

    /**
     * Update Store / Seller status in Database when Stripe completes KYC
     */
    private function handleAccountUpdated(object $account): void
    {
        $stripeAccountId = $account->id;
        $store = Store::where('stripe_number', $stripeAccountId)->first();

        if ($store) {
            $payoutsEnabled = $account->payouts_enabled ?? false;
            $chargesEnabled = $account->charges_enabled ?? false;
            $detailsSubmitted = $account->details_submitted ?? false;

            $metadata = $store->metadata ?? [];
            $metadata['stripe_payouts_enabled'] = $payoutsEnabled;
            $metadata['stripe_charges_enabled'] = $chargesEnabled;
            $metadata['stripe_details_submitted'] = $detailsSubmitted;

            $store->metadata = $metadata;
            $store->save();

            Log::info("Store stripe_number {$stripeAccountId} updated: payouts_enabled={$payoutsEnabled}");
        }
    }

    /**
     * Handle return redirect after Stripe onboarding
     */
    public function handleConnectReturn(Request $request)
    {
        $storeId = $request->input('store_id');
        $store = Store::find($storeId);
        $loginLinkUrl = null;

        if ($store && !empty($store->stripe_number)) {
            try {
                Stripe::setApiKey($this->secretKey);
                $account = Account::retrieve($store->stripe_number);

                $detailsSubmitted = $account->details_submitted ?? false;
                $payoutsEnabled = $account->payouts_enabled ?? false;

                $metadata = is_array($store->metadata) ? $store->metadata : (json_decode($store->metadata ?? '{}', true) ?: []);
                $metadata['stripe_payouts_enabled'] = $payoutsEnabled;
                $metadata['stripe_charges_enabled'] = $account->charges_enabled ?? false;
                $metadata['stripe_details_submitted'] = $detailsSubmitted;
                $store->metadata = $metadata;
                $store->save();

                if ($detailsSubmitted || $payoutsEnabled) {
                    try {
                        $loginLink = Account::createLoginLink($store->stripe_number);
                        $loginLinkUrl = $loginLink->url;
                    } catch (\Exception $e) {
                        Log::error('Error creating login link on return: ' . $e->getMessage());
                    }
                }
            } catch (\Exception $e) {
                Log::error('Error retrieving Stripe account on return: ' . $e->getMessage());
            }
        }

        if ($request->wantsJson() || $request->is('api/*')) {
            if ($loginLinkUrl) {
                return ApiResponseType::sendJsonResponse(
                    success: true,
                    message: 'Stripe Connect Express onboarding completed successfully!',
                    data: [
                        'store_id' => $storeId,
                        'stripe_number' => $store->stripe_number ?? null,
                        'payouts_enabled' => $store->metadata['stripe_payouts_enabled'] ?? false,
                        'dashboard_url' => $loginLinkUrl,
                    ]
                );
            }

            return ApiResponseType::sendJsonResponse(
                success: false,
                message: 'You have not connected to Express, please try again later.',
                data: null
            );
        }

        if (!empty($loginLinkUrl)) {
            return view('payments.stripe-connect-success', [
                'dashboard_url' => $loginLinkUrl,
                'store' => $store,
            ]);
        }

        return view('payments.stripe-connect-failed', [
            'message' => 'You have not connected to Express, please try again later.',
        ]);
    }

    /**
     * Handle reauth redirect if link expires
     */
    public function handleConnectReauth(Request $request): JsonResponse
    {
        return $this->createAccountOnboardingLink($request);
    }

    /**
     * Resolve 2-letter ISO country code for Stripe Connect account creation
     */
    private function resolveIso2Country(?string $requestCountry, ?Store $store): string
    {
        $supportedCountries = [
            'AT',
            'AU',
            'BE',
            'BG',
            'BR',
            'CA',
            'CH',
            'CY',
            'CZ',
            'DE',
            'DK',
            'EE',
            'ES',
            'FI',
            'FR',
            'GB',
            'GR',
            'HK',
            'HR',
            'HU',
            'IE',
            'IN',
            'IT',
            'JP',
            'LT',
            'LU',
            'LV',
            'MT',
            'MX',
            'MY',
            'NL',
            'NO',
            'NZ',
            'PL',
            'PT',
            'RO',
            'SE',
            'SG',
            'SI',
            'SK',
            'TH',
            'US'
        ];

        $candidate = null;

        // 1. If explicit 2-letter country code passed in request
        if (!empty($requestCountry) && strlen(trim($requestCountry)) === 2) {
            $candidate = strtoupper(trim($requestCountry));
        } elseif ($store) {
            $countryName = $store->country ? trim((string)$store->country) : '';
            $countryCode = $store->country_code ? trim((string)$store->country_code) : '';

            // 2. Try looking up in countries table ONLY IF countryName or countryCode is not empty
            if (!empty($countryName) || !empty($countryCode)) {
                $foundCountry = \App\Models\Country::query()
                    ->when(!empty($countryName), fn($q) => $q->where('name', $countryName))
                    ->when(empty($countryName) && !empty($countryCode), fn($q) => $q->where('phonecode', $countryCode))
                    ->first();

                if ($foundCountry && !empty($foundCountry->iso2)) {
                    $candidate = strtoupper(trim($foundCountry->iso2));
                }
            }

            if (!$candidate && !empty($countryCode) && strlen($countryCode) === 2 && !is_numeric($countryCode)) {
                $candidate = strtoupper($countryCode);
            }
        }

        // Stripe Connect cross-border rule: IN connected accounts cannot be created by AU platform accounts
        if ($candidate === 'IN') {
            $candidate = 'AU';
        }

        $finalCountry = ($candidate && in_array($candidate, $supportedCountries, true)) ? $candidate : 'AU';

        Log::info('Stripe Connect resolveIso2Country debug:', [
            'store_id' => $store->id ?? null,
            'store_country' => $store->country ?? null,
            'store_country_code' => $store->country_code ?? null,
            'resolved_candidate' => $candidate,
            'final_country' => $finalCountry,
        ]);

        return $finalCountry;
    }

    /**
     * Resolve valid email address for Stripe Account creation
     */
    private function resolveValidEmail(?Store $store, ?object $user): ?string
    {
        $storeEmail = $store ? trim((string)$store->contact_email) : '';
        if (!empty($storeEmail) && filter_var($storeEmail, FILTER_VALIDATE_EMAIL)) {
            return $storeEmail;
        }

        $userEmail = $user ? trim((string)$user->email) : '';
        if (!empty($userEmail) && filter_var($userEmail, FILTER_VALIDATE_EMAIL)) {
            return $userEmail;
        }

        return null;
    }

    /**
     * Web redirect for seller Stripe Connect onboarding (IBAN & KYC)
     */
    public function redirectToConnectOnboarding(Request $request, int $id)
    {
        try {
            $user = auth()->user();
            $store = Store::findOrFail($id);

            $seller = $user?->seller();
            if ($seller && (int)$store->seller_id !== (int)$seller->id) {
                return redirect()->back()->with('error', 'Unauthorized store access.');
            }

            Stripe::setApiKey($this->secretKey);

            if (!empty($store->stripe_number)) {
                try {
                    $account = Account::retrieve($store->stripe_number);
                    if (!empty($account->details_submitted) || !empty($account->payouts_enabled)) {
                        $metadata = is_array($store->metadata) ? $store->metadata : (json_decode($store->metadata ?? '{}', true) ?: []);
                        $metadata['stripe_payouts_enabled'] = true;
                        $store->metadata = $metadata;
                        $store->save();

                        return $this->redirectToConnectDashboard($request, $id);
                    }
                } catch (\Exception $e) {
                }
            }

            if (empty($store->stripe_number)) {
                $countryIso2 = $this->resolveIso2Country($request->input('country'), $store);
                $accountParams = [
                    'type' => 'express',
                    'country' => $countryIso2,
                    'capabilities' => [
                        'card_payments' => ['requested' => true],
                        'transfers' => ['requested' => true],
                    ],
                    'metadata' => [
                        'store_id' => (string)$store->id,
                        'seller_id' => (string)$store->seller_id,
                    ],
                ];

                $email = $this->resolveValidEmail($store, $user);
                if (!empty($email)) {
                    $accountParams['email'] = $email;
                }

                try {
                    $account = Account::create($accountParams);
                } catch (\Stripe\Exception\InvalidRequestException $e) {
                    if (str_contains(strtolower($e->getMessage()), 'cannot be created by platforms')) {
                        $accountParams['country'] = 'AU';
                        $account = Account::create($accountParams);
                    } else {
                        throw $e;
                    }
                }
                $store->stripe_number = $account->id;
                $store->save();
            }

            $accountLink = AccountLink::create([
                'account' => $store->stripe_number,
                'refresh_url' => route('seller.stores.stripe.onboarding', $store->id),
                'return_url' => route('stripe.connect.return', ['store_id' => $store->id]),
                'type' => 'account_onboarding',
            ]);

            return redirect()->away($accountLink->url);
        } catch (\Exception $e) {
            return redirect()->back()->with('error', 'You have not connected to Express, please try again later.');
        }
    }

    /**
     * Web redirect for seller Stripe Express Payout Dashboard
     */
    public function redirectToConnectDashboard(Request $request, int $id)
    {
        try {
            $user = auth()->user();
            $store = Store::findOrFail($id);

            $seller = $user?->seller();
            if ($seller && (int)$store->seller_id !== (int)$seller->id) {
                return redirect()->back()->with('error', 'Unauthorized store access.');
            }

            if (empty($store->stripe_number)) {
                return redirect()->back()->with('error', 'You have not connected to Express, please try again later.');
            }

            Stripe::setApiKey($this->secretKey);
            $loginLink = Account::createLoginLink($store->stripe_number);

            return redirect()->away($loginLink->url);
        } catch (\Exception $e) {
            return redirect()->back()->with('error', 'You have not connected to Express, please try again later.');
        }
    }
}
