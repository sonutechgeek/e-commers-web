<?php

namespace App\Services;

use App\Events\OrderPlaced;
use App\Jobs\ProcessOrder;
use App\Models\Coupon;
use App\Models\Order;
use App\Models\Product;
use Illuminate\Support\Facades\DB;

/**
 * CONCEPT: Service class combining Transactions, Events, and Jobs
 * CONCEPT: Database Transactions - all-or-nothing operation
 * CONCEPT: Event dispatching after successful order creation
 */
class OrderService
{
    public function __construct(private CartService $cartService)
    {
    }

    public function createFromCart(array $shippingData, ?string $couponCode = null): Order
    {
        $cartItems = $this->cartService->getItems();

        if ($cartItems->isEmpty()) {
            throw new \Exception('Your cart is empty.');
        }

        // ─── Database Transaction ──────────────────────────────────────────
        // If anything fails, ALL changes are rolled back
        return DB::transaction(function () use ($cartItems, $shippingData, $couponCode) {
            $subtotal = 0;
            $items    = [];

            // Build order items and check stock
            foreach ($cartItems as $cartItem) {
                $product = Product::lockForUpdate()->find($cartItem->product_id);

                if (!$product || !$product->is_active) {
                    throw new \Exception("Product '{$cartItem->product->name}' is no longer available.");
                }

                if ($product->stock_quantity < $cartItem->quantity) {
                    throw new \Exception("Not enough stock for '{$product->name}'.");
                }

                $price     = $product->current_price;
                $total     = $price * $cartItem->quantity;
                $subtotal += $total;

                $items[] = [
                    'product_id'   => $product->id,
                    'product_name' => $product->name,
                    'price'        => $price,
                    'quantity'     => $cartItem->quantity,
                    'total'        => $total,
                ];
            }

            // Apply coupon
            $discount = 0;
            $coupon   = null;
            if ($couponCode) {
                $coupon   = Coupon::where('code', strtoupper($couponCode))->valid()->first();
                $discount = $coupon?->calculateDiscount($subtotal) ?? 0;
            }

            $shipping = $subtotal >= 500 ? 0 : 50;
            $total    = $subtotal - $discount + $shipping;

            // Create the Order
            $order = Order::create([
                'user_id'          => auth()->id(),
                'coupon_id'        => $coupon?->id,
                'status'           => Order::STATUS_PENDING,
                'subtotal'         => $subtotal,
                'discount_amount'  => $discount,
                'shipping_amount'  => $shipping,
                'total_amount'     => $total,
                'shipping_address' => [
                    'name'    => $shippingData['shipping_name'],
                    'address' => $shippingData['shipping_address'],
                    'city'    => $shippingData['shipping_city'],
                    'country' => $shippingData['shipping_country'],
                    'zip'     => $shippingData['shipping_zip'],
                    'phone'   => $shippingData['shipping_phone'],
                ],
                'payment_method'  => $shippingData['payment_method'],
                'payment_status'  => 'pending',
                'notes'           => $shippingData['notes'] ?? null,
            ]);

            // Create order items
            $order->items()->createMany($items);

            // Decrease stock
            foreach ($items as $item) {
                Product::where('id', $item['product_id'])
                       ->decrement('stock_quantity', $item['quantity']);
            }

            // Increment coupon usage
            if ($coupon) {
                $coupon->increment('used_count');
            }

            // Clear cart
            $this->cartService->clear();

            // Fire Event (will trigger queued listener)
            OrderPlaced::dispatch($order);

            // Dispatch background job
            ProcessOrder::dispatch($order)->delay(now()->addMinutes(1));

            return $order;
        });
    }
}
