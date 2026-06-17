<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class OrderResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id'              => $this->id,
            'order_number'    => $this->order_number,
            'status'          => $this->status,
            'payment_status'  => $this->payment_status,
            'payment_method'  => $this->payment_method,
            'subtotal'        => $this->subtotal,
            'discount_amount' => $this->discount_amount,
            'shipping_amount' => $this->shipping_amount,
            'total_amount'    => $this->total_amount,
            'items_count'     => $this->item_count,
            'items'           => $this->whenLoaded('items', fn() => $this->items->map(fn($item) => [
                'product_name' => $item->product_name,
                'quantity'     => $item->quantity,
                'price'        => $item->price,
                'total'        => $item->total,
            ])),
            'created_at' => $this->created_at->toIso8601String(),
        ];
    }
}
