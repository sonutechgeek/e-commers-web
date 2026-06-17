<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Services\CartService;
use Illuminate\Http\Request;

/**
 * CONCEPT: Dependency Injection in controller constructor
 * CartService is automatically injected by Laravel's IoC container
 */
class CartController extends Controller
{
    public function __construct(private CartService $cart)
    {
    }

    public function index()
    {
        $items    = $this->cart->getItems();
        $subtotal = $this->cart->getSubtotal();
        $shipping = $subtotal >= 500 ? 0 : 50;
        $total    = $subtotal + $shipping;

        return view('user.cart.index', compact('items', 'subtotal', 'shipping', 'total'));
    }

    public function add(Request $request, Product $product)
    {
        $request->validate(['quantity' => 'integer|min:1|max:20']);

        try {
            $this->cart->add($product, $request->quantity ?? 1);
            $message = "'{$product->name}' added to cart!";
        } catch (\Exception $e) {
            return back()->with('error', $e->getMessage());
        }

        if ($request->wantsJson()) {
            return response()->json([
                'message'   => $message,
                'cartCount' => $this->cart->getCount(),
            ]);
        }

        return back()->with('success', $message);
    }

    public function update(Request $request, int $cartItemId)
    {
        $request->validate(['quantity' => 'required|integer|min:0|max:20']);

        try {
            $this->cart->update($cartItemId, $request->quantity);
        } catch (\Exception $e) {
            return back()->with('error', $e->getMessage());
        }

        return back()->with('success', 'Cart updated.');
    }

    public function remove(int $cartItemId)
    {
        $this->cart->remove($cartItemId);
        return back()->with('success', 'Item removed from cart.');
    }

    public function clear()
    {
        $this->cart->clear();
        return back()->with('success', 'Cart cleared.');
    }

    public function applyCoupon(Request $request)
    {
        $request->validate(['coupon_code' => 'required|string']);

        try {
            $result = $this->cart->applyCoupon($request->coupon_code, $this->cart->getSubtotal());
            session(['coupon' => [
                'code'     => $result['coupon']->code,
                'discount' => $result['discount'],
                'type'     => $result['coupon']->type,
                'value'    => $result['coupon']->value,
            ]]);
            return back()->with('success', "Coupon applied! You save ₹{$result['discount']}");
        } catch (\Exception $e) {
            return back()->with('error', $e->getMessage());
        }
    }
}
