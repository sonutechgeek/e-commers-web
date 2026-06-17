<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * CONCEPT: API Resources - control exactly what data is exposed via API
 * Prevents accidentally exposing sensitive fields
 * whenLoaded() avoids extra queries if relationship not loaded
 */
class ProductResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id'                  => $this->id,
            'name'                => $this->name,
            'slug'                => $this->slug,
            'description'         => $this->description,
            'short_description'   => $this->short_description,
            'price'               => $this->price,
            'sale_price'          => $this->sale_price,
            'current_price'       => $this->current_price,
            'is_on_sale'          => $this->is_on_sale,
            'discount_percentage' => $this->discount_percentage,
            'sku'                 => $this->sku,
            'stock_quantity'      => $this->stock_quantity,
            'is_in_stock'         => $this->is_in_stock,
            'is_active'           => $this->is_active,
            'is_featured'         => $this->is_featured,
            'image_url'           => $this->image_url,
            'average_rating'      => $this->average_rating,
            'category'            => $this->whenLoaded('category', fn() => [
                'id'   => $this->category->id,
                'name' => $this->category->name,
                'slug' => $this->category->slug,
            ]),
            'tags'     => $this->whenLoaded('tags', fn() => $this->tags->map(fn($t) => [
                'id'   => $t->id,
                'name' => $t->name,
                'slug' => $t->slug,
            ])),
            'reviews_count' => $this->when(isset($this->approved_reviews_count), $this->approved_reviews_count),
            'created_at'    => $this->created_at->toIso8601String(),
            'updated_at'    => $this->updated_at->toIso8601String(),
        ];
    }
}
