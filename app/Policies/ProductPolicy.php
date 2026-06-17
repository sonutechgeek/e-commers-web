<?php

namespace App\Policies;

use App\Models\Product;
use App\Models\User;

/**
 * CONCEPT: Laravel Policies for fine-grained authorization
 * Gates = simple closures, Policies = class-based for models
 *
 * Usage in controller: $this->authorize('update', $product)
 * Usage in blade: @can('update', $product)
 */
class ProductPolicy
{
    /** Admin can view any; regular users can too (public shop) */
    public function viewAny(?User $user): bool
    {
        return true;
    }

    public function view(?User $user, Product $product): bool
    {
        return $product->is_active || ($user && $user->isAdmin());
    }

    public function create(User $user): bool
    {
        return $user->hasPermissionTo('create products');
    }

    public function update(User $user, Product $product): bool
    {
        return $user->hasPermissionTo('edit products');
    }

    public function delete(User $user, Product $product): bool
    {
        return $user->hasPermissionTo('delete products');
    }

    public function restore(User $user, Product $product): bool
    {
        return $user->isAdmin();
    }

    public function forceDelete(User $user, Product $product): bool
    {
        return $user->isAdmin();
    }
}
