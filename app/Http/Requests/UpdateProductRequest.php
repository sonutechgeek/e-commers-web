<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateProductRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->user()->hasPermissionTo('edit products');
    }

    public function rules(): array
    {
        $productId = $this->route('product')?->id;

        return [
            'name'              => 'required|string|max:255',
            'description'       => 'nullable|string',
            'short_description' => 'nullable|string|max:500',
            'price'             => 'required|numeric|min:0',
            'sale_price'        => 'nullable|numeric|min:0|lt:price',
            'sku'               => "nullable|string|max:100|unique:products,sku,{$productId}",
            'stock_quantity'    => 'required|integer|min:0',
            'category_id'       => 'required|exists:categories,id',
            'is_active'         => 'boolean',
            'is_featured'       => 'boolean',
            'image'             => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
            'tags'              => 'nullable|array',
            'tags.*'            => 'exists:tags,id',
        ];
    }

    protected function prepareForValidation(): void
    {
        $this->merge([
            'is_active'   => $this->boolean('is_active'),
            'is_featured' => $this->boolean('is_featured'),
        ]);
    }
}
