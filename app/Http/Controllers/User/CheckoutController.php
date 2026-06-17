<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Http\Requests\StoreOrderRequest;
use App\Services\CartService;
use App\Services\OrderService;
use Illuminate\Http\Request;

/**
 * CONCEPT: Checkout flow using Services + Transactions
 */
class CheckoutController extends Controller
{
    public function __construct(
        private CartService $cartService,
        private OrderService $orderService,
    ) {
    }

    public function index()
    {
        $items = $this->cartService->getItems();

        if ($items->isEmpty()) {
            return redirect()->route('shop')->with('error', 'Your cart is empty.');
        }

        $subtotal = $this->cartService->getSubtotal();
        $coupon   = session('coupon');
        $discount = $coupon['discount'] ?? 0;
        $shipping = ($subtotal - $discount) >= 500 ? 0 : 50;
        $total    = $subtotal - $discount + $shipping;

        $profile = auth()->user()->profile;

        return view('user.checkout.index', compact('items', 'subtotal', 'coupon', 'discount', 'shipping', 'total', 'profile'));
    }

    public function store(StoreOrderRequest $request)
    {
        try {
            $order = $this->orderService->createFromCart(
                $request->validated(),
                session('coupon.code')
            );

            session()->forget('coupon'); // clear coupon after use

            return redirect()->route('user.orders.show', $order)
                ->with('success', "Order #{$order->order_number} placed successfully!");
        } catch (\Exception $e) {
            return back()->with('error', $e->getMessage())->withInput();
        }
    }
}
