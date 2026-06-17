<?php

namespace App\Jobs;

use App\Models\Order;
use App\Models\Product;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Log;

/**
 * CONCEPT: Queued Jobs for async processing (inventory, email, receipts)
 * ShouldQueue = pushed to queue, not run synchronously
 * retry/timeout properties control failure behavior
 *
 * Dispatch: ProcessOrder::dispatch($order);
 * Run worker: php artisan queue:work
 */
class ProcessOrder implements ShouldQueue
{
    use Queueable;

    public int $tries   = 3;
    public int $timeout = 60;

    public function __construct(public readonly Order $order)
    {
    }

    public function handle(): void
    {
        // Decrease product stock for each item in the order
        foreach ($this->order->items as $item) {
            Product::where('id', $item->product_id)
                ->where('stock_quantity', '>=', $item->quantity)
                ->decrement('stock_quantity', $item->quantity);
        }

        // Update order status to processing
        $this->order->update(['status' => Order::STATUS_PROCESSING]);

        Log::info("Order {$this->order->order_number} processed successfully.");
    }

    public function failed(\Throwable $exception): void
    {
        Log::error("Order {$this->order->order_number} processing failed: " . $exception->getMessage());
    }
}
