<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class StoreOrderRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->check();
    }

    public function rules(): array
    {
        return [
            'shipping_name'    => 'required|string|max:255',
            'shipping_address' => 'required|string|max:500',
            'shipping_city'    => 'required|string|max:100',
            'shipping_country' => 'required|string|max:100',
            'shipping_zip'     => 'required|string|max:20',
            'shipping_phone'   => 'required|string|max:20',
            'payment_method'   => 'required|in:cod,card,upi',
            'coupon_code'      => 'nullable|string|exists:coupons,code',
            'notes'            => 'nullable|string|max:1000',
        ];
    }

    public function messages(): array
    {
        return [
            'coupon_code.exists' => 'The coupon code you entered is invalid.',
        ];
    }
}
