<?php

namespace App\Services;

use App\Models\CartItem;
use App\Models\Coupon;
use App\Models\Product;
use Illuminate\Support\Collection;

/**
 * CONCEPT: Service Class - encapsulates business logic outside of controllers
 * Single Responsibility: CartService handles only cart operations
 * Can be injected via constructor in controllers (Dependency Injection)
 */
class CartService
{
    public function getItems(): Collection
    {
        if (!auth()->check()) {
            return collect();
        }

        return auth()->user()
            ->cartItems()
            ->with(['product.category'])
            ->get();
    }

    public function add(Product $product, int $quantity = 1): CartItem
    {
        if (!$product->is_in_stock) {
            throw new \Exception("Product '{$product->name}' is out of stock.");
        }

        $cartItem = CartItem::firstOrNew([
            'user_id'    => auth()->id(),
            'product_id' => $product->id,
        ]);

        $newQty = ($cartItem->exists ? $cartItem->quantity : 0) + $quantity;

        if ($newQty > $product->stock_quantity) {
            throw new \Exception("Only {$product->stock_quantity} items available.");
        }

        $cartItem->quantity = $newQty;
        $cartItem->save();

        return $cartItem;
    }

    public function update(int $cartItemId, int $quantity): void
    {
        $item = CartItem::where('id', $cartItemId)
                        ->where('user_id', auth()->id())
                        ->firstOrFail();

        if ($quantity <= 0) {
            $item->delete();
            return;
        }

        if ($quantity > $item->product->stock_quantity) {
            throw new \Exception("Only {$item->product->stock_quantity} items available.");
        }

        $item->update(['quantity' => $quantity]);
    }

    public function remove(int $cartItemId): void
    {
        CartItem::where('id', $cartItemId)
                ->where('user_id', auth()->id())
                ->delete();
    }

    public function clear(): void
    {
        CartItem::where('user_id', auth()->id())->delete();
    }

    public function getSubtotal(): float
    {
        return $this->getItems()
            ->sum(fn ($item) => $item->quantity * $item->product->current_price);
    }

    public function applyCoupon(string $code, float $subtotal): array
    {
        $coupon = Coupon::where('code', strtoupper($code))->first();

        if (!$coupon || !$coupon->isValid()) {
            throw new \Exception('Invalid or expired coupon code.');
        }

        if ($subtotal < $coupon->min_order_amount) {
            throw new \Exception("Minimum order amount is ₹{$coupon->min_order_amount} for this coupon.");
        }

        $discount = $coupon->calculateDiscount($subtotal);

        return [
            'coupon'   => $coupon,
            'discount' => $discount,
            'final'    => $subtotal - $discount,
        ];
    }

    public function getCount(): int
    {
        if (!auth()->check()) return 0;
        return CartItem::where('user_id', auth()->id())->sum('quantity');
    }
}
