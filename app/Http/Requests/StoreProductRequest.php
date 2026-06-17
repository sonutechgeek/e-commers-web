<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

/**
 * CONCEPT: Form Request Validation
 * Separates validation logic from controllers (Single Responsibility)
 * Automatically returns 422 JSON or redirects back with errors
 */
class StoreProductRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->user()->hasPermissionTo('create products');
    }

    public function rules(): array
    {
        return [
            'name'              => 'required|string|max:255',
            'description'       => 'nullable|string',
            'short_description' => 'nullable|string|max:500',
            'price'             => 'required|numeric|min:0',
            'sale_price'        => 'nullable|numeric|min:0|lt:price',
            'sku'               => 'nullable|string|max:100|unique:products,sku',
            'stock_quantity'    => 'required|integer|min:0',
            'category_id'       => 'required|exists:categories,id',
            'is_active'         => 'boolean',
            'is_featured'       => 'boolean',
            'image'             => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
            'tags'              => 'nullable|array',
            'tags.*'            => 'exists:tags,id',
        ];
    }

    public function messages(): array
    {
        return [
            'price.required'          => 'Product price is required.',
            'sale_price.lt'           => 'Sale price must be less than the regular price.',
            'category_id.exists'      => 'Selected category does not exist.',
            'image.max'               => 'Image must be smaller than 2MB.',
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
