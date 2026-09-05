<?php

namespace App\Observers;

use App\Enums\NotificationTypeEnum;
use App\Enums\Subscription\SubscriptionTransactionStatusEnum;
use App\Models\SubscriptionTransaction;
use App\Services\NotificationService;
use Illuminate\Support\Facades\Log;

class SubscriptionTransactionObserver
{

    /**
     * Handle the SubscriptionTransaction "created" event.
     * Notify seller and admins that a subscription purchase was initiated.
     */
    public function created(SubscriptionTransaction $txn): void
    {
        try {
            $sellerUserId = $txn->seller?->user?->id;

            // Notify Seller
            if ($sellerUserId) {
                app(NotificationService::class)->createNotification([
                    'type'    => NotificationTypeEnum::PAYMENT(),
                    'user_id' => $sellerUserId,
                    'sent_to' => 'seller',
                    'title'   => __('labels.subscription_purchase_initiated'),
                    'message' => __('labels.subscription_purchase_initiated_seller_msg', [
                        'plan' => $txn->plan?->name ?? 'N/A',
                        'amount' => (string) $txn->amount,
                        'gateway' => $txn->payment_gateway ?? 'gateway',
                        'status' => (string) $txn->status,
                    ]),
                    'metadata' => [
                        'subscription_transaction_id' => $txn->id,
                        'seller_subscription_id' => $txn->seller_subscription_id,
                        'plan_id' => $txn->plan_id,
                        'amount' => (string) $txn->amount,
                        'status' => (string) $txn->status,
                        'payment_gateway' => $txn->payment_gateway,
                        'transaction_id' => $txn->transaction_id,
                    ],
                ]);
            }

            // Notify Admins (generic admin feed)
            app(NotificationService::class)->createNotification([
                'type'    => NotificationTypeEnum::PAYMENT(),
                'sent_to' => 'admin',
                'title'   => __('labels.seller_subscription_purchase_initiated'),
                'message' => __('labels.seller_subscription_purchase_initiated_admin_msg', [
                    'seller_id' => $txn->seller_id,
                    'plan' => $txn->plan?->name ?? 'N/A',
                    'status' => (string) $txn->status,
                ]),
                'metadata' => [
                    'subscription_transaction_id' => $txn->id,
                    'seller_id' => $txn->seller_id,
                    'plan_id' => $txn->plan_id,
                    'amount' => (string) $txn->amount,
                    'status' => (string) $txn->status,
                    'payment_gateway' => $txn->payment_gateway,
                    'transaction_id' => $txn->transaction_id,
                ],
            ]);
        } catch (\Throwable $e) {
            Log::error('SubscriptionTransactionObserver created notify failed: ' . $e->getMessage());
        }
    }

    /**
     * Handle the SubscriptionTransaction "updated" event.
     * On status changes (e.g., COMPLETED/FAILED), notify seller and admins.
     */
    public function updated(SubscriptionTransaction $txn): void
    {
        try {
            if (!$txn->wasChanged('status')) {
                return; // Only care about status updates
            }

            $newStatus = (string) $txn->status;

            $titleKey = 'labels.subscription_payment_update';
            if ($newStatus === (string) SubscriptionTransactionStatusEnum::COMPLETED()) {
                $titleKey = 'labels.subscription_payment_completed';
            } elseif ($newStatus === (string) SubscriptionTransactionStatusEnum::FAILED()) {
                $titleKey = 'labels.subscription_payment_failed';
            }

            $sellerUserId = $txn->seller?->user?->id;

            // Notify Seller
            if ($sellerUserId) {
                app(NotificationService::class)->createNotification([
                    'type'    => NotificationTypeEnum::PAYMENT(),
                    'user_id' => $sellerUserId,
                    'sent_to' => 'seller',
                    'title'   => __($titleKey),
                    'message' => __('labels.subscription_payment_updated_seller_msg', [
                        'plan' => $txn->plan?->name ?? 'N/A',
                        'status' => $newStatus,
                        'amount' => (string) $txn->amount,
                    ]),
                    'metadata' => [
                        'subscription_transaction_id' => $txn->id,
                        'seller_subscription_id' => $txn->seller_subscription_id,
                        'plan_id' => $txn->plan_id,
                        'amount' => (string) $txn->amount,
                        'status' => $newStatus,
                        'payment_gateway' => $txn->payment_gateway,
                        'transaction_id' => $txn->transaction_id,
                    ],
                ]);
            }

            // Notify Admins
            app(NotificationService::class)->createNotification([
                'type'    => NotificationTypeEnum::PAYMENT(),
                'sent_to' => 'admin',
                'title'   => __($titleKey),
                'message' => __('labels.seller_subscription_payment_updated_admin_msg', [
                    'seller_id' => $txn->seller_id,
                    'plan' => $txn->plan?->name ?? 'N/A',
                    'status' => $newStatus,
                ]),
                'metadata' => [
                    'subscription_transaction_id' => $txn->id,
                    'seller_id' => $txn->seller_id,
                    'plan_id' => $txn->plan_id,
                    'amount' => (string) $txn->amount,
                    'status' => $newStatus,
                    'payment_gateway' => $txn->payment_gateway,
                    'transaction_id' => $txn->transaction_id,
                ],
            ]);
        } catch (\Throwable $e) {
            Log::error('SubscriptionTransactionObserver updated notify failed: ' . $e->getMessage());
        }
    }
}
